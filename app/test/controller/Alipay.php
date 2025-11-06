<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/12/9/009
 * Time: 20:17
 */

namespace app\test\controller;


use think\Session;

class Alipay extends Common
{


    public function step3(){
        $this->assign('param',Session::get('param'));
        return $this->fetch();
    }

    public function step2(){

        //dump($this->param);

        Session::set('param',$this->param);
        $this->assign('param',$this->param);
        return $this->fetch();
    }


    public function step1(){

        return $this->fetch();
    }

}