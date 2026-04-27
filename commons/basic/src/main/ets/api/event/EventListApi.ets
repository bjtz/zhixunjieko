import { RequestAxios } from '../../utils/Request'
import {
  EventCategory,
  EventCategoryCreateBody,
  EventCreateBody,
  EventListItem,
  EventListQuery,
  EventUpdateBody,
  PageData
} from './EventTypes'

export class EventListApi {
  private static readonly CATEGORY_BASE = '/api/event/list/api/categories/'
  private static readonly EVENT_BASE = '/api/event/list/api/events/'

  static async getCategories(): Promise<PageData<EventCategory>> {
    const res = await RequestAxios.get<PageData<EventCategory>>(EventListApi.CATEGORY_BASE)
    return res.data.data
  }

  static async createCategory(body: EventCategoryCreateBody): Promise<EventCategory> {
    const res = await RequestAxios.post<EventCategory>(EventListApi.CATEGORY_BASE, body)
    return res.data.data
  }

  static async getEvents(params?: EventListQuery): Promise<PageData<EventListItem>> {
    const res = await RequestAxios.get<PageData<EventListItem>>(EventListApi.EVENT_BASE, params)
    return res.data.data
  }

  static async createEvent(body: EventCreateBody): Promise<EventListItem> {
    const res = await RequestAxios.post<EventListItem>(EventListApi.EVENT_BASE, body)
    return res.data.data
  }

  static async getEventDetail(id: number): Promise<EventListItem> {
    const res = await RequestAxios.get<EventListItem>(`/api/events/${id}/`)
    return res.data.data
  }

  static async updateEvent(id: number, body: EventUpdateBody): Promise<EventListItem> {
    const res = await RequestAxios.put<EventListItem>(`${EventListApi.EVENT_BASE}${id}/`, body)
    return res.data.data
  }

  static async deleteEvent(id: number): Promise<void> {
    await RequestAxios.delete<void>(`${EventListApi.EVENT_BASE}${id}/`)
  }
}
