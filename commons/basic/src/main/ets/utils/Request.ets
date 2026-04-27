// 1、导入 axios
import axios, { AxiosError, AxiosRequestConfig, AxiosResponse, InternalAxiosRequestConfig } from "@ohos/axios"
import { auth } from "./Auth"
import { promptAction } from "@kit.ArkUI"
import { LogUtil } from './Log'


export const baseURL = "https://jsonplaceholder.typicode.com"


// 2、创建 axios 实例
export const axiosInstance = axios.create({
  baseURL,
  timeout: 20000
})



// 3、创建 axios 请求拦截器

axiosInstance.interceptors.request.use((config: InternalAxiosRequestConfig) => {
  // 通过请求头将 token 发送至后台
  const token = auth.GetUser().token
  if (token) {
    config.headers.Authorization = "Bearer " + token
  }
  return config
},(error: AxiosError) => {
  return Promise.reject(error)
})


// 4、创建 axios 响应拦截器

// 增加后端请求错误的类型
export interface APIErrorType {
  message: string
  msg: string
  code: string
}

// 4. 创建axios响应拦截器
axiosInstance.interceptors.response.use((response: AxiosResponse) => {
  return response
},
  // todo 请求失败（用户密码错误）时返回
  (error: AxiosError<APIErrorType>) => {
    if (error.response?.status === 400) {
      // 400 一般是参数错误，后端有响应错误信息
      promptAction.showToast({ message: error.response.data.message })
    } else if (error.response?.status === 401) {
      // 进行信息提示
      promptAction.showToast({ message: '登录信息已过期，请重新登录' })

      // 清除用户信息
      auth.DeleteUser()

      // 跳转到登录页
      // MKNavPathStack.pushPath({ name: "LoginView" })
    }

    return Promise.reject(error)
  })




// 5、自定义并封装请求方法
export interface HttpResponse<T> {
  code: string | number,
  message?: string,
  data: T
}

export type ResponseType<T> = AxiosResponse<HttpResponse<T>>

// 5. 封装并导出自定义请求
export class RequestAxios {
  // static get<T>(url: string, config?: AxiosRequestConfig): Promise<ResponseType<T>> {
  //   return axiosInstance.get<null, ResponseType<T>>(url, config)
  // }

  static get<T>(url: string, params?: object): Promise<ResponseType<T>> {
    return axiosInstance.get<null, ResponseType<T>>(url, { params })
  }

  static post<T>(url: string, data?: object): Promise<ResponseType<T>> {
    return axiosInstance.post<null, ResponseType<T>>(url, data)
  }

  static put<T>(url: string, data?: object): Promise<ResponseType<T>> {
    return axiosInstance.put<null, ResponseType<T>>(url, data)
  }

  static delete<T>(url: string, config?: AxiosRequestConfig): Promise<ResponseType<T>> {
    return axiosInstance.delete<null, ResponseType<T>>(url, config)
  }
}