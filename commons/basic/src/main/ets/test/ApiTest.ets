import { LoggerUtil } from '../utils/Logger'
import { RequestAxios } from '../utils/Request'

// 定义测试数据类型
interface Post {
  userId: number
  id: number
  title: string
  body: string
}

interface PostData {
  title: string
  body: string
  userId?: number
}

// 测试接口调用
export class ApiTest {
  // 测试网络连接
  static async testNetworkConnection() {
    try {
      LoggerUtil.info('开始测试网络连接')
      
      // 测试GET请求
      LoggerUtil.info('测试GET请求')
      const response = await RequestAxios.get<Post>('/posts/1')
      LoggerUtil.info('GET请求成功:', JSON.stringify(response.data))
      
      // 测试POST请求
      LoggerUtil.info('测试POST请求')
      const postData: PostData = { title: '测试标题', body: '测试内容', userId: 1 }
      const postResponse = await RequestAxios.post<Post>('/posts', postData)
      LoggerUtil.info('POST请求成功:', JSON.stringify(postResponse.data))
      
      // 测试PUT请求
      LoggerUtil.info('测试PUT请求')
      const putData: PostData = { title: '更新的标题', body: '更新的内容' }
      const putResponse = await RequestAxios.put<Post>('/posts/1', putData)
      LoggerUtil.info('PUT请求成功:', JSON.stringify(putResponse.data))
      
      // 测试DELETE请求
      LoggerUtil.info('测试DELETE请求')
      await RequestAxios.delete<void>('/posts/1')
      LoggerUtil.info('DELETE请求成功')
      
      LoggerUtil.info('网络连接测试完成')
    } catch (error) {
      LoggerUtil.error('网络连接测试失败:', error)
    }
  }
  
  // 运行所有测试
  static async runAllTests() {
    LoggerUtil.info('开始运行所有接口测试')
    await ApiTest.testNetworkConnection()
    LoggerUtil.info('所有接口测试完成')
  }
}
