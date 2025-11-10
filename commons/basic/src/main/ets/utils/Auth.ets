import { RkUser } from '../viewmodel'
import { preferences } from '@kit.ArkData'


// 1.获取仓库
// const store = preferences.getPreferencesSync()
// 2.给仓库写入数据
// store.putSync  getSync  delSync


class Auth {
  // todo 存储全局用户信息（包含 token）
  KEY: string = 'user'

  // 获取/创建仓库
  context?: Context

  // 持久化数据的方法
  ForeverUser() {
    PersistentStorage.persistProp(auth.KEY,{} as RkUser)
  }

  // 获取上下文
  getStore() {
    // 上下文获取：1.ability:this.context  2.ui界面：getContext()
    return preferences.getPreferencesSync(this.context || getContext(), {
      name: 'UserTokenStore'
    })
  }


  // 获取登录的用户信息
  GetUser() {
    return AppStorage.get<RkUser>(this.KEY) || {} as RkUser
  }

  // 保存用户数据（包含 token）
  SaveUser(user: string) {
    AppStorage.setOrCreate(this.KEY,user)
  }

  // 删除用户数据（包含 token）
  DeleteUser() {
    AppStorage.setOrCreate(this.KEY,{} as RkUser)
  }


}

export const auth = new Auth()