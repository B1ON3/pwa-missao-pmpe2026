/**
 * Tipos TypeScript espelhando as tabelas do Supabase (schema public).
 */

export interface Profile {
  id: string
  nome: string
  apelido: string | null
  avatar_url: string | null
  pontos_totais: number
  streak_dias: number
  ultima_atividade: string | null
  created_at: string
}

export interface Materia {
  id: string
  nome: string
  slug: string
  cor: string
  peso: number
  ordem: number
}

export interface JornadaUnidade {
  id: string
  materia_id: string
  titulo: string
  descricao: string | null
  ordem: number
  created_at: string
}

export interface Alternativa {
  letra: string
  texto: string
}

export interface Questao {
  id: string
  materia_id: string
  unidade_id: string | null
  assunto: string | null
  enunciado: string
  alternativas: Alternativa[]
  gabarito: string
  comentario: string | null
  banca: string
  pegadinha: boolean
  created_at: string
}

export interface Flashcard {
  id: string
  materia_id: string
  unidade_id: string | null
  frente: string
  verso: string
  autor_id: string | null
  created_at: string
}

export interface ParItem {
  esq: string
  dir: string
}

export interface ExercicioPares {
  id: string
  materia_id: string
  unidade_id: string | null
  titulo: string
  pares: ParItem[]
  created_at: string
}

export interface RespostaUsuario {
  id: string
  user_id: string
  questao_id: string
  acertou: boolean
  tempo_seg: number
  created_at: string
}

export interface RevisaoSrs {
  id: string
  user_id: string
  item_tipo: 'questao' | 'flashcard' | 'pares'
  item_id: string
  nivel: number
  acertos_consecutivos: number
  proxima_revisao: string
  updated_at: string
}

export interface Simulado {
  id: string
  titulo: string
  tempo_limite_min: number
  nota_corte_pct: number
  questoes_ids: string[]
  created_at: string
}

export interface SimuladoTentativa {
  id: string
  simulado_id: string
  user_id: string
  acertos: number
  total_questoes: number
  tempo_gasto_seg: number
  aprovado: boolean
  detalhes_por_materia: Record<string, { acertos: number; total: number }> | null
  created_at: string
}
