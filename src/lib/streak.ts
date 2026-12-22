/**
 * Regras de data do streak.
 *
 * O dia do treino é sempre o dia civil de Brasília (America/Sao_Paulo):
 * uma nova sequência só pode ser contada depois das 23:59 no horário de
 * Brasília, ou seja, a partir das 00:00 do dia seguinte.
 */

export const TIMEZONE_BRASILIA = 'America/Sao_Paulo'

const formatadorDataBrasilia = new Intl.DateTimeFormat('en-US', {
  timeZone: TIMEZONE_BRASILIA,
  year: 'numeric',
  month: '2-digit',
  day: '2-digit',
})

const formatadorOffsetBrasilia = new Intl.DateTimeFormat('en-US', {
  timeZone: TIMEZONE_BRASILIA,
  timeZoneName: 'longOffset',
})

/** Retorna a data civil de Brasília no formato YYYY-MM-DD. */
export function dataBrasilia(instante: Date = new Date()): string {
  const partes = formatadorDataBrasilia.formatToParts(instante)
  const ano = partes.find((parte) => parte.type === 'year')?.value ?? ''
  const mes = partes.find((parte) => parte.type === 'month')?.value ?? ''
  const dia = partes.find((parte) => parte.type === 'day')?.value ?? ''
  return `${ano}-${mes}-${dia}`
}

/**
 * Normaliza o valor de `profiles.ultima_atividade` para YYYY-MM-DD no fuso
 * de Brasília. A coluna no Supabase é `date`, então o valor já chega como
 * `YYYY-MM-DD`; timestamps antigos também são tratados com segurança.
 */
export function normalizarDataBrasilia(valor: string | null | undefined): string | null {
  if (!valor) return null
  const texto = valor.trim()
  if (!texto) return null

  if (/^\d{4}-\d{2}-\d{2}$/.test(texto)) return texto

  const data = new Date(texto)
  if (Number.isNaN(data.getTime())) return null
  return dataBrasilia(data)
}

/** Retorna o dia civil anterior (YYYY-MM-DD) de uma data de Brasília. */
export function diaAnteriorBrasilia(dataISO: string): string {
  const [ano, mes, dia] = dataISO.split('-').map(Number)
  const data = new Date(Date.UTC(ano, mes - 1, dia))
  data.setUTCDate(data.getUTCDate() - 1)
  return data.toISOString().slice(0, 10)
}

function offsetMinutosBrasilia(instante: Date): number {
  const nome =
    formatadorOffsetBrasilia.formatToParts(instante).find((parte) => parte.type === 'timeZoneName')
      ?.value ?? ''
  const match = /^GMT([+-])(\d{2}):(\d{2})$/.exec(nome)
  if (!match) return -180
  const sinal = match[1] === '-' ? -1 : 1
  return sinal * (Number(match[2]) * 60 + Number(match[3]))
}

/** Início do dia civil de Brasília como timestamp ISO (para consultas no banco). */
export function inicioDiaBrasiliaISO(instante: Date = new Date()): string {
  const hoje = dataBrasilia(instante)
  const [ano, mes, dia] = hoje.split('-').map(Number)
  const meiaNoiteUTC = Date.UTC(ano, mes - 1, dia)
  const offsetInicial = offsetMinutosBrasilia(new Date(meiaNoiteUTC))
  const offset = offsetMinutosBrasilia(new Date(meiaNoiteUTC - offsetInicial * 60_000))
  return new Date(meiaNoiteUTC - offset * 60_000).toISOString()
}

interface ResultadoStreak {
  /** Data de hoje em Brasília (YYYY-MM-DD). */
  hoje: string
  /** true quando este é o primeiro estudo do dia em Brasília. */
  primeiroEstudoHoje: boolean
  /** Novo valor de streak_dias após creditar o estudo. */
  streak: number
  /** Valor a gravar em profiles.ultima_atividade (YYYY-MM-DD). */
  ultima: string
}

/**
 * Calcula o streak após uma atividade.
 * - Várias atividades no mesmo dia de Brasília contam como um único dia.
 * - Atividade no dia seguinte (dia civil de Brasília) incrementa em 1.
 * - Se o último estudo foi antes de ontem, a sequência recomeça em 1.
 */
export function calcularNovoStreak(
  streakDias: number,
  ultimaAtividade: string | null | undefined,
  instante: Date = new Date(),
): ResultadoStreak {
  const hoje = dataBrasilia(instante)
  const ultima = normalizarDataBrasilia(ultimaAtividade)
  const streakAtual = Number.isFinite(streakDias) ? Math.max(0, Math.trunc(streakDias)) : 0

  if (ultima === hoje) {
    return {
      hoje,
      primeiroEstudoHoje: false,
      streak: streakAtual,
      ultima: hoje,
    }
  }

  const eraOntem = ultima !== null && ultima === diaAnteriorBrasilia(hoje)
  return {
    hoje,
    primeiroEstudoHoje: true,
    streak: eraOntem ? streakAtual + 1 : 1,
    ultima: hoje,
  }
}

/**
 * Streak que deve aparecer na interface.
 * Se o último estudo foi hoje ou ontem (em Brasília), a sequência segue viva;
 * se já passou um dia inteiro sem treinar, o foguinho apaga (0).
 */
export function streakAtivo(
  streakDias: number,
  ultimaAtividade: string | null | undefined,
  instante: Date = new Date(),
): number {
  if (!Number.isFinite(streakDias) || streakDias <= 0) return 0

  const ultima = normalizarDataBrasilia(ultimaAtividade)
  if (!ultima) return 0

  const hoje = dataBrasilia(instante)
  if (ultima === hoje || ultima === diaAnteriorBrasilia(hoje)) return streakDias
  return 0
}
