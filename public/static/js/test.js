function btn_test(){
    alert('for test');
}

function btn_call_api(){
    pywebview.api.init('btn_call_api測試').then(showResponse)
}

function showResponse(response) {
    let container = document.getElementById('response-container')
    container.innerText = response.message
    container.style.display = 'block'
}