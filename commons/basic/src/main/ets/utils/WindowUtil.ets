// import { display, UIContext, window } from '@kit.ArkUI';
// import { BusinessError } from '@kit.BasicServicesKit';
// import { hilog } from '@kit.PerformanceAnalysisKit';
// import { StartOptions, AbilityConstant, Want, common } from '@kit.AbilityKit';
// import { resourceManager } from '@kit.LocalizationKit';
// import { sensor } from '@kit.SensorServiceKit';
//
// export enum ImmersiveType {
//   NORMAL,
//   IMMERSIVE,
//   FULLSCREEN_IMMERSIVE
// }
//
// export class WindowUtil {
//   public uiContext?: UIContext;
//   public mainWindow: window.Window;
//   public mainWindowInfo: WindowInfo = new WindowInfo();
//   // [Start windowStatusChange]
//   public onStatusTypeChange: (statusType: window.WindowStatusType) => void = (statusType: window.WindowStatusType) => {
//     this.mainWindowInfo.windowStatusType = statusType;
//   }
//   // [StartExclude windowStatusChange]
//   // [Start WindowSizeChange]
//   public onWindowSizeChange: (windowSize: window.Size) => void = (windowSize: window.Size) => {
//     this.mainWindowInfo.windowSize = windowSize;
//     this.mainWindowInfo.widthBp = this.uiContext!.getWindowWidthBreakpoint();
//     this.mainWindowInfo.heightBp = this.uiContext!.getWindowHeightBreakpoint();
//   };
//   // [StartExclude WindowSizeChange]
//   // [Start onAvoidAreaChange]
//   public onAvoidAreaChange: (avoidOptions: window.AvoidAreaOptions) => void =
//     (avoidOptions: window.AvoidAreaOptions) => {
//       if (avoidOptions.type === window.AvoidAreaType.TYPE_SYSTEM) {
//         this.mainWindowInfo.AvoidSystem = avoidOptions.area;
//       } else if (avoidOptions.type === window.AvoidAreaType.TYPE_CUTOUT) {
//         this.mainWindowInfo.AvoidCutout = avoidOptions.area;
//       } else if (avoidOptions.type === window.AvoidAreaType.TYPE_SYSTEM_GESTURE) {
//         this.mainWindowInfo.AvoidSystemGesture = avoidOptions.area;
//       } else if (avoidOptions.type === window.AvoidAreaType.TYPE_KEYBOARD) {
//         this.mainWindowInfo.AvoidKeyboard = avoidOptions.area;
//       } else if (avoidOptions.type === window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR) {
//         this.mainWindowInfo.AvoidNavigationIndicator = avoidOptions.area;
//       }
//     };
//   // [StartExclude onAvoidAreaChange]
//
//   constructor(mainWindow: window.Window) {
//     this.mainWindow = mainWindow;
//   }
//
//   setImmersiveType(type: ImmersiveType) {
//     if (type === ImmersiveType.NORMAL) {
//       this.mainWindow.setWindowLayoutFullScreen(false)
//         .then(() => {
//           hilog.info(0x0000, 'testLog', `Succeeded in setting immersive mode.`);
//         })
//         .catch((err: BusinessError) => {
//           hilog.error(0x0000, 'testLog', `Failed to set immersive mode. Code: ${err.code}, message: ${err.message}`);
//         });
//       this.setSystemBarEnabled(true);
//       // Only used after the function loadContent() or setUIContent().
//       this.mainWindow.setWindowDecorVisible(true);
//       this.recover();
//     } else if (type === ImmersiveType.IMMERSIVE) {
//       this.mainWindow.setWindowLayoutFullScreen(true)
//         .then(() => {
//           hilog.info(0x0000, 'testLog', `Succeeded in setting immersive mode.`);
//         })
//         .catch((err: BusinessError) => {
//           hilog.error(0x0000, 'testLog', `Failed to set immersive mode. Code: ${err.code}, message: ${err.message}`);
//         });
//       this.setSystemBarEnabled(true);
//       this.mainWindow.setWindowDecorVisible(false);
//       this.recover();
//     } else if (type === ImmersiveType.FULLSCREEN_IMMERSIVE) {
//       this.mainWindow.setWindowLayoutFullScreen(true)
//         .then(() => {
//           hilog.info(0x0000, 'testLog', `Succeeded in setting immersive mode.`);
//         })
//         .catch((err: BusinessError) => {
//           hilog.error(0x0000, 'testLog', `Failed to set immersive mode. Code: ${err.code}, message: ${err.message}`);
//         });
//       if (this.mainWindow.getWindowStatus() === window.WindowStatusType.MAXIMIZE ||
//         (this.mainWindow.getWindowStatus() === window.WindowStatusType.FLOATING &&
//           this.mainWindow.getWindowDecorHeight() !== 0)) {
//         this.mainWindow.maximize()
//           .then(() => {
//             hilog.info(0x0000, 'testLog', `Succeeded in maximizing the window.`);
//           })
//           .catch((err: BusinessError) => {
//             hilog.error(0x0000, 'testLog', `Failed to maximize the window. Code: ${err.code}, message: ${err.message}`);
//           });
//       }
//       this.setSystemBarEnabled(false);
//       // [Start setWindowDecorVisible]
//       this.mainWindow.setWindowDecorVisible(false);
//       // [End setWindowDecorVisible]
//     }
//     this.mainWindowInfo.isImmersive = type;
//   }
//
//   setUIContext() {
//     this.uiContext = this.mainWindow.getUIContext();
//   }
//
//   setSystemBarEnabled(isVisible: boolean): void {
//     this.mainWindow.setSpecificSystemBarEnabled('status', isVisible)
//       .then(() => {
//         hilog.info(0x0000, 'testLog', `Succeeded in setting status bar to be invisible.`);
//       })
//       .catch((err: BusinessError) => {
//         hilog.error(0x0000, 'testLog',
//           `Failed to set status bar to be invisible. Code: ${err.code}, message: ${err.message}`);
//       });
//     this.mainWindow.setSpecificSystemBarEnabled('navigationIndicator', isVisible)
//       .then(() => {
//         hilog.info(0x0000, 'testLog', `Succeeded in setting navigation indicator to be invisible.`);
//       })
//       .catch((err: BusinessError) => {
//         hilog.error(0x0000, 'testLog',
//           `Failed to set navigation indicator to be invisible. Code: ${err.code}, message: ${err.message}`);
//       });
//   }
//
//   recover(): void {
//     if (this.mainWindow.getWindowStatus() === window.WindowStatusType.FULL_SCREEN) {
//       this.mainWindow.recover()
//         .then(() => {
//           hilog.info(0x0000, 'testLog', `Succeeded in recovering the window.`);
//         })
//         .catch((err: BusinessError) => {
//           hilog.error(0x0000, 'testLog', `Failed to recover the window. Code: ${err.code}, message: ${err.message}`);
//         });
//     }
//   }
//
//   // [Start setPreferredOrientation]
//   setWindowOrientation(orientation: window.Orientation): void {
//     this.mainWindow.setPreferredOrientation(orientation)
//       .then(() => {
//         hilog.info(0x0000, 'testLog', `Succeeded in setting window orientation.`);
//         // Update window orientation.
//         this.mainWindowInfo.orientation = orientation;
//       })
//       .catch((err: BusinessError) => {
//         hilog.error(0x0000, 'testLog', `Failed to set window orientation. Code: ${err.code}, message: ${err.message}`);
//       });
//   }
//   // [End setPreferredOrientation]
//
//   // [Start getWindowAvoidArea]
//   // [Start updateBreakpoint]
//   // [EndExclude windowStatusChange]
//   // [EndExclude WindowSizeChange]
//   // [EndExclude onAvoidAreaChange]
//   updateWindowInfo(): void {
//     // [StartExclude getWindowAvoidArea]
//     // [StartExclude onAvoidAreaChange]
//     // [StartExclude WindowSizeChange]
//     // [StartExclude updateBreakpoint]
//     // First time get window status.
//     this.mainWindowInfo.windowStatusType = this.mainWindow.getWindowStatus();
//     this.mainWindow.on('windowStatusChange', this.onStatusTypeChange);
//     // [Start getWindowProperties]
//     // [StartExclude windowStatusChange]
//     // First time get window size.
//     let width: number = this.mainWindow.getWindowProperties().windowRect.width;
//     let height: number = this.mainWindow.getWindowProperties().windowRect.height;
//     let windowSize: window.Size = {
//       width: width,
//       height: height
//     }
//     this.mainWindowInfo.windowSize = windowSize;
//     // [End getWindowProperties]
//     // [EndExclude updateBreakpoint]
//     // First time get width/height breakpoint.
//     this.mainWindowInfo.widthBp = this.uiContext!.getWindowWidthBreakpoint();
//     this.mainWindowInfo.heightBp = this.uiContext!.getWindowHeightBreakpoint();
//     // [StartExclude updateBreakpoint]
//     // [EndExclude WindowSizeChange]
//     // Register for window size change monitoring, update window size and width/height breakpoint.
//     this.mainWindow.on('windowSizeChange', this.onWindowSizeChange);
//     // [StartExclude WindowSizeChange]
//
//     // [EndExclude getWindowAvoidArea]
//     // First time get avoid area infos.
//     this.mainWindowInfo.AvoidSystem = this.mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM);
//     this.mainWindowInfo.AvoidNavigationIndicator =
//       this.mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR);
//     this.mainWindowInfo.AvoidCutout = this.mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_CUTOUT);
//     this.mainWindowInfo.AvoidSystemGesture =
//       this.mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM_GESTURE);
//     this.mainWindowInfo.AvoidKeyboard = this.mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_KEYBOARD);
//     // [StartExclude getWindowAvoidArea]
//     // [EndExclude onAvoidAreaChange]
//     this.mainWindow.on('avoidAreaChange', this.onAvoidAreaChange);
//     // [EndExclude windowStatusChange]
//     // [EndExclude updateBreakpoint]
//     // [EndExclude WindowSizeChange]
//     // [EndExclude getWindowAvoidArea]
//   }
//   // [End onAvoidAreaChange]
//   // [End windowStatusChange]
//   // [End updateBreakpoint]
//   // [End WindowSizeChange]
//   // [End getWindowAvoidArea]
//
//   release(): void {
//     this.mainWindow.off('windowStatusChange');
//     this.mainWindow.off('windowSizeChange');
//     this.mainWindow.off('avoidAreaChange');
//   }
//
//   // [Start setSplitScreen]
//   setSplitScreen(bundleName: string, abilityName: string, moduleName: string): void {
//     // [StartExclude setSplitScreen]
//     // [Start getContext]
//     let context = this.uiContext?.getHostContext() as common.UIAbilityContext;
//     // [End getContext]
//     // [EndExclude setSplitScreen]
//     // Create StartOptions and set them to the main window mode.
//     let option: StartOptions = { windowMode: AbilityConstant.WindowMode.WINDOW_MODE_SPLIT_PRIMARY };
//     let want: Want = { bundleName: bundleName, abilityName: abilityName, moduleName: moduleName };
//     context.startAbility(want, option);
//   }
//   // [End setSplitScreen]
//
//   // [Start cancelSplitScreen]
//   cancelSplitScreen(): void {
//     let context = this.uiContext?.getHostContext() as common.UIAbilityContext;
//     context.terminateSelf();
//   }
//   // [End cancelSplitScreen]
//
//   // [Start setWindowLimits]
//   setWindowLimits(maxWidth: number, maxHeight: number, minWidth: number, minHeight: number): void {
//     let windowLimits: window.WindowLimits = {
//       maxWidth: maxWidth,
//       maxHeight: maxHeight,
//       minWidth: minWidth,
//       minHeight: minHeight
//     }
//     let promise = this.mainWindow.setWindowLimits(windowLimits);
//     promise.then((data: window.WindowLimits) => {
//       hilog.info(0x0000, 'testLog', `Succeeded in changing the window limits. Cause: ${JSON.stringify(data)}`);
//     }).catch((err: BusinessError) => {
//       hilog.error(0x0000, 'testLog',
//         `Failed to change the window limits. Cause code: ${err.code}, message: ${err.message}`);
//     });
//   }
//
//   // [End setWindowLimits]
//
//   // [Start resize]
//   resize(width: number, height: number): void {
//     this.mainWindow.resize(width, height, (err: BusinessError) => {
//       const errCode: number = err.code;
//       if (errCode) {
//         hilog.error(0x0000, 'testLog',
//           `Failed to change the window size. Cause code: ${err.code}, message: ${err.message}`);
//         return;
//       }
//       hilog.info(0x0000, 'testLog', 'Succeeded in changing the window size.');
//     });
//   }
//   // [End resize]
//
//   queryOrientationByDisplay(): void {
//     // [Start queryOrientationByDisplay]
//     let displayClass: display.Display | null = display.getDefaultDisplaySync();
//     hilog.info(0x0000, 'testLog', `The Orientation is ${displayClass.orientation}`);
//     // [End queryOrientationByDisplay]
//   }
//
//   queryOrientationByResourceManager(): void {
//     // [Start queryByByRM]
//     let info: resourceManager.Direction | undefined =
//       this.uiContext?.getHostContext()?.resourceManager.getConfigurationSync().direction;
//     hilog.info(0x0000, 'testLog', `The Orientation is ${info}`);
//     // [End queryByByRM]
//   }
//
//   // [Start queryDegree]
//   queryDegree(): void {
//     sensor.on(sensor.SensorId.GRAVITY, (data: sensor.GravityResponse) => {
//       let degree: number = 0;
//       degree = this.getCalDegree(data.x, data.y, data.z);
//     })
//   }
//
//   getCalDegree(x: number, y: number, z: number): number {
//     let degree: number = 0;
//     // three is Effective Delta Angle Threshold Coefficient.
//     if ((x * x + y * y) * 3 < z * z) {
//       return degree;
//     }
//     degree = 90 - (Number)(Math.round(Math.atan2(y, -x) / Math.PI * 180));
//     return degree >= 0 ? degree % 360 : degree % 360 + 360;
//   }
//   // [End queryDegree]
// }
//
// // [Start WindowInfo]
// @Observed
// export class WindowInfo {
//   // Window status.
//   public windowStatusType: window.WindowStatusType = window.WindowStatusType.UNDEFINED;
//   // Is the window an immersive layout.
//   public isImmersive: ImmersiveType = ImmersiveType.NORMAL;
//   // Window orientation.
//   public orientation: window.Orientation = window.Orientation.UNSPECIFIED;
//   // Window size.
//   public windowSize: window.Size = { width: 0, height: 0 };
//   // Width/height breakpoint.
//   public widthBp: WidthBreakpoint = WidthBreakpoint.WIDTH_XS;
//   public heightBp: HeightBreakpoint = HeightBreakpoint.HEIGHT_SM;
//   // Avoid area infos.
//   public AvoidSystem?: window.AvoidArea;
//   public AvoidNavigationIndicator?: window.AvoidArea;
//   public AvoidCutout?: window.AvoidArea;
//   public AvoidSystemGesture?: window.AvoidArea;
//   public AvoidKeyboard?: window.AvoidArea;
// }
// // [End WindowInfo]
// // [End WindowUtil]