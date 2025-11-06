<?
namespace app\rcs\logic;

use think\Session;

class Index extends Common
{

    public function register($param) {
        //dump($param);
        return ['code'=>'0','msg'=>'註冊完成 ','data'=>$param];
    }

    public function login($param){

        $captcha = $param['captcha'];
        if (!captcha_check($captcha)) {
            return ['code'=>'2','msg'=>'驗證碼錯誤'];
        }

        $userM = $this->modelUser;
        $user = $userM->getInfo(['login_id'=>$param['login_id']]);

        if(empty($user)){
            return ['code'=>'3','msg'=>'用戶登入錯誤1'];
        } else {
            $user = $user->toArray();
        }

        if(empty($user['is_work'])){
            return ['code'=>'4','msg'=>'帳號停用'];
        }

        if(md5($user['pwd']) != $param['pwd']){
            return ['code'=>'5','msg'=>'密碼錯誤'];
        }

        $user['token'] = md5($user['login_id'] . $user['pwd'] . time());

        $this->modelUser->setInfo($user);

        Session::set('user',$user);
        $url = '/rcs/main/index';
        return ['code'=>'0','msg'=>'登入完成','data'=>$url,];
    }

    public function pwd($param){

        if(!Session::has('safe')){
            return ['code'=>'3','msg'=>'登入錯誤2'];
        }

        $admin = Session::get('safe');

        //dump($param);
        if($admin['pwd'] != $param['pwd']){
            return ['code'=>'3','msg'=>'密码錯誤'];
        }

        //ip白名单检查
//        $allow_ip = ['114.33.104.14','114.33.111.36','45.32.12.193','127.0.0.1'];
//        $ip = $req->ip();
//        if( ! in_array($ip,$allow_ip)){
//            return json(['code'=>'5','msg'=>'地點錯誤']);
//        }

        //管理後台
        if($admin['admin_type'] == 1){
            Session::set('admin',$admin);
            $url = '/rcs/admin/index';
        } else if($admin['admin_type'] == 2 || $admin['admin_type'] == 3){   //代理後台
            Session::set('agent',$admin);
            $url = '/rcs/agency/index';
        } else {
            Session::delete('safe');
            $url = 'http://www.baidu.com';
        }

        return ['code'=>'0','msg'=>'登入完成','data'=>$url];
    }


}