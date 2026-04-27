import { WidthBreakpointType,BreakPointType, BreakPointConstants, LoggerUtil, fetchEventListLogEvent } from 'basic';


@Entry
@Component
export struct HomeIndex {
  @State message: string = 'Hello World';

  async onFetchData(): Promise<void> {
    await fetchEventListLogEvent()
  }

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
          .onClick(async () => {
            this.message = 'Welcome';
            await this.onFetchData()
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}