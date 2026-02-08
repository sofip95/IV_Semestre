var v1;
v1 = 3;
function use_var() {
    let v1;
    v1 = 5;
    alert(v1);
}
function set_input(field_id){
    let input = document.getElementById(field_id);
    input.value = v1;
}
document.addEventListener('DOMContentLoaded',(event)=> {
    set_input('field');
});