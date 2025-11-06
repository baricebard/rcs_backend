<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/5/18/018
 * Time: 16:50
 */

namespace app\common\model;


class TransLogAgent extends ModelBase
{

    public function addTransLog($agent,$be_credit,$af_credit,$credit_type,$trans_type,$record_type,$record_id){

        $data = [
            'agent_id' => $agent['id'],
            //'login_id' => $user['login_id'],
            //'nickname' => $user['nickname'],
            'be_credit' => $be_credit,
            'af_credit' => $af_credit,
            'credit_type' => $credit_type,
            'trans_type' => $trans_type,
            'record_type' => $record_type,
            'record_id' => $record_id
        ];

        $data['id'] = $this->addInfo($data);

        return $data;
    }

}