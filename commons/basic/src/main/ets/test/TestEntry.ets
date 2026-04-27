import { ApiTest } from './ApiTest'

// 运行API测试
ApiTest.runAllTests().catch((error: Error) => {
  console.error('测试运行失败:', error)
})
