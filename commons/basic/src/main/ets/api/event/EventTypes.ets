export interface PageData<T> {
  count: number
  next: string | null
  previous: string | null
  results: T[]
}

export interface EventCategory {
  id: number
  category: string
  category_display: string
  description: string
}

export interface EventListItem {
  id: number
  device: number
  device_name: string
  device_id: string
  event_category: number
  event_category_name: string
  description: string
  event_time: string
  status: string
  status_display: string
  location: string
  latitude: string
  longitude: string
  images: string[]
  resolution: string
}

export interface EventDetailListItem {
  id: number
  title: string
  description: string
  event_time: string
  status: number
  status_name: string
  category: number
  category_name: string
  source: number
  source_name: string
  latitude: string
  longitude: string
  location: string
  images: string[]
  video_url: string
  created_at: string
  updated_at: string
}

export interface EventAnalysis {
  id: number
  event?: number
  cause: string
  recommendations: string
  analysis_time: string
}

export interface EventProgress {
  id: number
  event?: number
  status: string
  status_display: string
  notes: string
  progress_time: string
}

export interface EventDetail extends EventDetailListItem {
  analysis?: EventAnalysis
  progress_list?: EventProgress[]
}

export interface EventStatistics {
  total_events: number
  by_status: Record<string, number>
  by_category: Record<string, number>
  resolution_time_avg: number
  pending_events: number
}

export interface OperationResult {
  message: string
}

export interface AddAnalysisResult extends OperationResult {
  analysis_id: number
  event_id: number
}

export interface AddProgressResult extends OperationResult {
  progress_id: number
  event_id: number
}

export interface AddAnalysisBody {
  cause: string
  recommendations: string
}

export interface AddProgressBody {
  status: string
  notes: string
}

export interface EventCategoryCreateBody {
  category: string
  description?: string
}

export interface EventCreateBody {
  device: number
  event_category: number
  description: string
  location?: string
  latitude?: string
  longitude?: string
  images?: string[]
}

export interface EventUpdateBody {
  device: number
  event_category: number
  description: string
  status: string
  location?: string
  latitude?: string
  longitude?: string
  images?: string[]
  resolution?: string
}

export interface EventListQuery {
  page?: number
  device?: number
  event_category?: number
  status?: string
  location?: string
  ordering?: string
}

export interface EventDetailCreateBody {
  title: string
  description: string
  event_time: string
  category: number
  source?: number
  latitude?: string
  longitude?: string
  location?: string
  images?: string[]
  video_url?: string
}

export interface EventDetailQuery {
  page?: number
  category?: number
  status?: number
  search?: string
  start_date?: string
  end_date?: string
  ordering?: string
}
