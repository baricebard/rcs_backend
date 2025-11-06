<?
namespace app\rcs\logic;

use think\Session;

class MainAcc extends Common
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

    //查詢已發送訊息
    public function getSentList($param){
        
    }

    //查詢已發送過的訊息內容
    public function getMsgInfo($param){
        
    }
}