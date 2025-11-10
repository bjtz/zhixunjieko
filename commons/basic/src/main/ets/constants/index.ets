import { emitter } from "@kit.BasicServicesKit";

export class BreakPointConstants {
  // 手表等超小屏
  static XS: string = "xs"
  // 手机竖屏
  static SM: string = 'sm'
  // 手机横屏，折叠屏
  static MD: string = 'md';
  // 平板，2in1 设备
  static LG: string = 'lg';
  // AppStorage 中的 key
  static BREAK_POINT_KEY: string = 'currentBreakPoint'
}

export class EmitterKey {
  static CHANGE_TAB: emitter.InnerEvent = { eventId: 10001 }
}