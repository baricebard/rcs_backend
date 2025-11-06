<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/6/25/025
 * Time: 0:16
 */

namespace app\rcs\controller;

use think\Session;

class Base extends Common
{
    public function _initialize(){

        parent::_initialize();
        if(!Session::has('user') ){
            Session::delete('safe');
            $this->redirect('/rcs/index/index');
        }

        return true;
    }

}