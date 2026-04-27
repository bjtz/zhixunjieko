import { EventListApi } from '../api/event/EventListApi'
import { PageData, EventListItem } from '../api/event/EventTypes'
import { LoggerUtil } from '../utils/Logger'

export interface EventApiResponse<T> {
  code: number
  message: string
  data: T
}

export interface EventApiErrorData {
  error: string
}

type ErrorValue = Error | string | number | Object | null | undefined

function buildSuccessResponse(data: PageData<EventListItem>): EventApiResponse<PageData<EventListItem>> {
  return {
    code: 200,
    message: '获取成功',
    data: data
  }
}

function buildErrorResponse(error: ErrorValue): EventApiResponse<EventApiErrorData> {
  const errorData: EventApiErrorData = {
    error: JSON.stringify(error)
  }
  return {
    code: 500,
    message: '获取失败',
    data: errorData
  }
}

function buildPrettyLog(label: string, payload: Object): string {
  return `[${label}]\n${JSON.stringify(payload, null, 2)}`
}

// async 自定义事件：请求接口并输出结构化日志
export async function fetchEventListLogEvent(): Promise<void> {
  try {
    const responseData: EventApiResponse<PageData<EventListItem>> =
      buildSuccessResponse(await EventListApi.getEvents({ page: 1 }))
    LoggerUtil.info(buildPrettyLog('获取', responseData))
  } catch (error) {
    const responseData: EventApiResponse<EventApiErrorData> = buildErrorResponse(error)
    LoggerUtil.error(buildPrettyLog('获取失败', responseData))
  }
}
