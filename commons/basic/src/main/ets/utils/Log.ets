// 1. 安装日志工具

// 2. 引入安装的日志工具
import { Log } from "@abner/log"

// 3. 对日志工具进行初始化
Log.init({
  tag: "shop_logger",
  domain: 0x0101,
  close: false,
  isHilog: true,
  showLogLocation: true,
  logSize: 1024
})

// 3. 导出日志工具
export { Log as LogUtil }