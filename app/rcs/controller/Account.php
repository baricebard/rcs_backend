<?
namespace app\rcs\controller;

use think\Request;

class Account extends Common
{
    public function version(){
        dump(THINK_VERSION);
    }
}