import { Logger, LogLevel } from '@aurora/logger';

// 使用默认配置初始化
Logger.init();

// 使用自定义配置初始化
Logger.init({
  domain: 0x0001,            // 自定义域ID
  tag: "MyApp",              // 自定义标签
  minLogLevel: LogLevel.Info,// 最小日志级别
  chunkSize: 1024,           // 日志分段大小
  showSourceLocation: true   // 显示源码位置
});


export { Logger as LoggerUtil }