<?php
namespace http;

/**
 * Class HttpClient 170403
 * Auth:andy
 */
class HttpClient {
	var $ch ;
	var $debug = true;
	var $error_msg;
	var $error_no="";
	function __construct($debug = false) {
		$this->debug = $debug;
		$this->init();
	}
	function init()	{
		$this->ch = curl_init();
		curl_setopt($this->ch, CURLOPT_FAILONERROR, true);
		curl_setopt($this->ch, CURLOPT_FOLLOWLOCATION, false);
		curl_setopt($this->ch, CURLOPT_ENCODING , 'gzip, deflate ,sdch');
		curl_setopt($this->ch, CURLOPT_SSL_VERIFYPEER, 0);
		//global $CONFIG;
		//curl_setopt($this->ch, CURLOPT_USERAGENT, 'WEB_LIB_GI_'.$CONFIG['cagent']);
	}

    function set_nobody($statue=false)
    {
        curl_setopt($this->ch, CURLOPT_NOBODY, $statue);

    }

    function set_responser_header($statue=false)
    {
        curl_setopt($this->ch, CURLOPT_HEADER, $statue);

    }

    function get_header()
    {

        $headerSize = curl_getinfo($this->ch, CURLINFO_HEADER_SIZE);
        $result = curl_exec($this->ch);
        return substr($result, 0, $headerSize);
    }


    function set_followlocation($followlocation=false)
    {
        curl_setopt($this->ch, CURLOPT_FOLLOWLOCATION, $followlocation);

    }
	function set_credentials($username,$password) {
		curl_setopt($this->ch, CURLOPT_USERPWD, "$username:$password");
	}
	function set_referrer($referrer_url) {
		curl_setopt($this->ch, CURLOPT_REFERER, $referrer_url);
	}
	function set_user_agent($useragent)	{
		curl_setopt($this->ch, CURLOPT_USERAGENT, $useragent);
	}
	function include_response_headers($value) {
		curl_setopt($this->ch, CURLOPT_HEADER, $value);
	}
    function set_headers($header_arr) {
        curl_setopt($this->ch, CURLOPT_HTTPHEADER, $header_arr);
    }
	function set_proxy($proxy) {
		curl_setopt($this->ch, CURLOPT_PROXY, $proxy);
	}
	function send_post_data($url, $postdata, $ip=null, $timeout=60)	{
	    //dump($url);
        //dump($postdata);
		curl_setopt($this->ch, CURLOPT_URL,$url);
		curl_setopt($this->ch, CURLOPT_RETURNTRANSFER,true);
		if($ip)	{
			if($this->debug) {
				echo "Binding to ip $ip\n";
			}
			curl_setopt($this->ch,CURLOPT_INTERFACE,$ip);
		}
		curl_setopt($this->ch, CURLOPT_TIMEOUT, $timeout);
		curl_setopt($this->ch, CURLOPT_POST, true);

		$post_array = array();
		if(is_array($postdata))	{
			foreach($postdata as $key=>$value) {
				$post_array[] = $key . "=" . $value;
			}

			$post_string = implode("&",$post_array);

			if($this->debug) {
				echo "Url: $url\nPost String: $post_string\n";
			}
		} else {
			$post_string = $postdata;
		}

		curl_setopt($this->ch, CURLOPT_POSTFIELDS, $post_string);
		$result = curl_exec($this->ch);
        //dump($result);

        //dump(curl_errno($this->ch));
		if(curl_errno($this->ch)) {
		    //dump('debug');
		    //dump($this->debug);
			if($this->debug) {
				echo "Error Occured in Curl\n";
				echo "Error number: " .curl_errno($this->ch) ."\n";
				echo "Error message: " .curl_error($this->ch)."\n";
			}
            return false;
		} else {
			return $result;
		}
	}
	function fetch_url($url, $ip=null, $timeout=60)	{
		 
		curl_setopt($this->ch, CURLOPT_URL,$url);
		curl_setopt($this->ch, CURLOPT_HTTPGET,true);
		curl_setopt($this->ch, CURLOPT_RETURNTRANSFER,true);

		if($ip) {
			if($this->debug) {
				echo "Binding to ip $ip\n";
			}
			curl_setopt($this->ch,CURLOPT_INTERFACE,$ip);
		}

		curl_setopt($this->ch, CURLOPT_TIMEOUT, $timeout);

		$result = curl_exec($this->ch);

		if(curl_errno($this->ch)) {
			if($this->debug) {
				echo "Error Occured in Curl\n";
				echo "Error number: " .curl_errno($this->ch) ."\n";
				echo "Error message: " .curl_error($this->ch)."\n";
			}
			return false;
		} else {
			return $result;
		}
	}

	function fetch_into_file($url, $fp, $ip=null, $timeout=5) {

		curl_setopt($this->ch, CURLOPT_URL,$url);
		curl_setopt($this->ch, CURLOPT_HTTPGET, true);
		curl_setopt($this->ch, CURLOPT_FILE, $fp);
		if($ip)	{
			if($this->debug) {
				echo "Binding to ip $ip\n";
			}
			curl_setopt($this->ch, CURLOPT_INTERFACE, $ip);
		}

		curl_setopt($this->ch, CURLOPT_TIMEOUT, $timeout);
		$result = curl_exec($this->ch);
		if(curl_errno($this->ch)) {
			if($this->debug) {
				echo "Error Occured in Curl\n";
				echo "Error number: " .curl_errno($this->ch) ."\n";
				echo "Error message: " .curl_error($this->ch)."\n";
			}

			return false;
		} else {
			return true;
		}
	}

	/**
	 * Send multipart post data to the target URL	 
	 * return data returned from url or false if error occured
	 * (contribution by vule nikolic, vule@dinke.net)
	 * @param string url
	 * @param array assoc post data array ie. $foo['post_var_name'] = $value
	 * @param array assoc $file_field_array, contains file_field name = value - path pairs
	 * @param string ip address to bind (default null)
	 * @param int timeout in sec for complete curl operation (default 30 sec)
	 * @return string data
	 * @access public
	 */
	function send_multipart_post_data($url, $postdata, $file_field_array=array(), $ip=null, $timeout=30) {
		curl_setopt($this->ch, CURLOPT_URL, $url);
		curl_setopt($this->ch, CURLOPT_RETURNTRANSFER, true);
		if($ip)	{
			if($this->debug) {
				echo "Binding to ip $ip\n";
			}
			curl_setopt($this->ch,CURLOPT_INTERFACE,$ip);
		}
		curl_setopt($this->ch, CURLOPT_TIMEOUT, $timeout);
		curl_setopt($this->ch, CURLOPT_POST, true);
		$headers = array("Expect: ");
		curl_setopt($this->ch, CURLOPT_HTTPHEADER, $headers);
		$result_post = array();

		$post_array = array();
		$post_string_array = array();
		if(!is_array($postdata)) {
			return false;
		}

		foreach($postdata as $key=>$value) {
			$post_array[$key] = $value;
			$post_string_array[] = urlencode($key)."=".urlencode($value);
		}

		$post_string = implode("&",$post_string_array);


		if($this->debug) {
			echo "Post String: $post_string\n";
		}
		if(!empty($file_field_array)) {
			foreach($file_field_array as $var_name => $var_value) {
				if(strpos(PHP_OS, "WIN") !== false) $var_value = str_replace("/", "\\", $var_value); // win hack
				$file_field_array[$var_name] = "@".$var_value;
			}
		}
		$result_post = array_merge($post_array, $file_field_array);
		curl_setopt($this->ch, CURLOPT_POSTFIELDS, $result_post);

		$result = curl_exec($this->ch);

		if(curl_errno($this->ch)) {
			if($this->debug) {
				echo "Error Occured in Curl\n";
				echo "Error: " .curl_errno($this->ch) ."\n";
				echo "Message: " .curl_error($this->ch)."\n";
			}

			return false;
		} else {
			return $result;
		}
	}

	/**
	 * Set file location where cookie data will be stored and send on each new request
	 * @param string absolute path to cookie file (must be in writable dir)
	 * @access public
	 */
	function store_cookies($cookie_file) {

		curl_setopt ($this->ch, CURLOPT_COOKIEFILE, $cookie_file);
	}

	/**
	 * Set custom cookie
	 * @param string cookie
	 * @access public
	 */
	function set_cookie($cookie) {
		curl_setopt ($this->ch, CURLOPT_COOKIE, $cookie);
	}

	/**
	 * Get last URL info 
	 * usefull when original url was redirected to other location	
	 * @access public
	 * @return string url
	 */
	function get_effective_url() {
		return curl_getinfo($this->ch, CURLINFO_EFFECTIVE_URL);
	}

	/**
	 * Get http response code	 
	 * @access public
	 * @return int
	 */
	function get_http_response_code() {
		return curl_getinfo($this->ch, CURLINFO_HTTP_CODE);
	}

	/**
	 * Return last error message and error number
	 * @return string error msg
	 * @access public
	 */
	function get_error_msg() {
		echo "Error: " .curl_errno($this->ch) ."\n";
		echo "Message3: " .curl_error($this->ch)."\n";
        return ;
	}
	function close() {
		curl_close($this->ch);
	}
}