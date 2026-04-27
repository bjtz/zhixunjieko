import { RequestAxios } from '../../utils/Request'
import {
  AddAnalysisBody,
  AddAnalysisResult,
  AddProgressBody,
  AddProgressResult,
  EventAnalysis,
  EventDetail,
  EventDetailCreateBody,
  EventDetailListItem,
  EventDetailQuery,
  EventProgress,
  EventStatistics,
  PageData
} from './EventTypes'

export class EventDetailApi {
  private static readonly EVENT_BASE = '/api/event/detail/api/events/'

  static async getEvents(params?: EventDetailQuery): Promise<PageData<EventDetailListItem>> {
    const res = await RequestAxios.get<PageData<EventDetailListItem>>(EventDetailApi.EVENT_BASE, params)
    return res.data.data
  }

  static async createEvent(body: EventDetailCreateBody): Promise<EventDetailListItem> {
    const res = await RequestAxios.post<EventDetailListItem>(EventDetailApi.EVENT_BASE, body)
    return res.data.data
  }

  static async getEventDetail(id: number): Promise<EventDetail> {
    const res = await RequestAxios.get<EventDetail>(`${EventDetailApi.EVENT_BASE}${id}/`)
    return res.data.data
  }

  static async addAnalysis(id: number, cause: string, recommendations: string): Promise<AddAnalysisResult> {
    const body: AddAnalysisBody = { cause, recommendations }
    const res = await RequestAxios.post<AddAnalysisResult>(`${EventDetailApi.EVENT_BASE}${id}/add_analysis/`, body)
    return res.data.data
  }

  static async getAnalysisList(id: number): Promise<EventAnalysis[]> {
    const res = await RequestAxios.get<EventAnalysis[]>(`${EventDetailApi.EVENT_BASE}${id}/analysis_list/`)
    return res.data.data
  }

  static async addProgress(id: number, status: string, notes: string): Promise<AddProgressResult> {
    const body: AddProgressBody = { status, notes }
    const res = await RequestAxios.post<AddProgressResult>(`${EventDetailApi.EVENT_BASE}${id}/add_progress/`, body)
    return res.data.data
  }

  static async getProgressList(id: number): Promise<EventProgress[]> {
    const res = await RequestAxios.get<EventProgress[]>(`${EventDetailApi.EVENT_BASE}${id}/progress_list/`)
    return res.data.data
  }

  static async getStatistics(): Promise<EventStatistics> {
    const res = await RequestAxios.get<EventStatistics>(`${EventDetailApi.EVENT_BASE}statistics/`)
    return res.data.data
  }
}
