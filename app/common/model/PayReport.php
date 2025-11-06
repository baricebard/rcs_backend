<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/12/1/001
 * Time: 22:10
 */

namespace app\common\model;


use think\Db;

class PayReport extends ModelBase
{

    /**
     * @param $agent_sn
     * @param $start_ts
     * @param $end_ts
     * @return array
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function report($agent_sn,$start_ts,$end_ts){

        $orderM = Db::name('PayOrder');

        $success = $orderM
            ->field('IFNULL(sum(pay_amount), 0) as amount , IFNULL(count(pay_amount), 0) as count')
            ->where('agent_sn','=',$agent_sn)
            ->where('order_status','>=','2')
            ->where('order_type','=','deposit')
            ->where('create_time','between',[$start_ts,$end_ts])
            ->find();

        $fail = $orderM
            ->field('IFNULL(sum(amount), 0) as amount , IFNULL(count(amount), 0) as count')
            ->where('agent_sn','=',$agent_sn)
            ->where('order_status','=','1')
            ->where('order_type','=','deposit')
            ->where('create_time','between',[$start_ts,$end_ts])
            ->find();

        $withdraw = $orderM
            ->field('IFNULL(sum(pay_amount), 0) as amount , IFNULL(count(pay_amount), 0) as count')
            ->where('agent_sn','=',$agent_sn)
            ->where('order_status','>=','2')
            ->where('order_type','=','withdraw')
            ->where('create_time','between',[$start_ts,$end_ts])
            ->find();


        $res = [
            'amount_success' => $success['amount'],
            'amount_fail' => $fail['amount'],
            'count_success' => $success['count'],
            'count_fail' => $fail['count'],
            'withdraw_amount' => $withdraw['amount'],
            'withdraw_count' => $withdraw['count']
        ];

        return $res;
    }

}