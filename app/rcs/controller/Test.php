<?
namespace app\rcs\controller;

use think\Request;
use app\rcs\logic;

class Test extends Common
{
    public function test(){
        dump(genUuid());
    }
}