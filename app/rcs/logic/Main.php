<?
namespace app\rcs\logic;

use think\Session;

class Main extends Common
{
    // public function _initialize(){
    //     parent::_initialize();
    // }

    public function getUserInfo(){
        $user = Session::get('user');
        if($user){
            return $user;
        }else{
            return false;
        }
    }

    public function setPwd($param){

        if(empty($param['new_pwd'])){
            return ['code'=>'10033','msg'=>'参数不足'];
        }

        $agent = Session::get('agent');
        $agent['pwd'] = $param['new_pwd'];

        $this->modelAgent->setInfo(['id'=>$agent['id'],'pwd'=>$agent['pwd']]);

        Session::set('agent',$agent);

        return ['code'=>'0','setPwd'];

    }
}