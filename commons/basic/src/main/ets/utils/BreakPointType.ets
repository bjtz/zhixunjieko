import { BreakPointConstants } from '../../../../Index'

interface BreakPointTypeOption<T> {
  xs?: T
  sm?: T
  md?: T
  lg?: T
}

export class BreakPointType<T> {
  options: BreakPointTypeOption<T>

  constructor(option: BreakPointTypeOption<T>) {
    this.options = option
  }

  getValue(currentBreakPoint: string) {
    if (currentBreakPoint === BreakPointConstants.XS) {
      return this.options.xs
    } else if (currentBreakPoint === BreakPointConstants.SM) {
      return this.options.sm
    } else if (currentBreakPoint === BreakPointConstants.MD) {
      return this.options.md
    } else if (currentBreakPoint === BreakPointConstants.LG) {
      return this.options.lg
    } else {
      return undefined
    }
  }
}