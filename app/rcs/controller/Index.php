<?
namespace app\rcs\controller;

use think\Request;

class Index extends Common
{
    public function version(){
        dump(THINK_VERSION);
    }

    public function login(){

        $req = Request::instance();
        if(!$req->isPost()||
            !$req->has('login_id') ||
            !$req->has('safe_code')||
            !$req->has('pwd') ||
            !$req->has('env') ||
            !$req->has('captcha')){
            return json(['code'=>'1','msg'=>'參數不足']);
        }

        $res = $this->logicIndex->login($this->param);
        //dump($res);

        return json($res);
    }

    public function register(){
        $res = $this->logicIndex->register($this->param);
    }
    
    public function index(){
        
        //print 'RCS CC System';
        return $this->fetch();
    }

    public function reg(){
        return $this->fetch();
    }
}