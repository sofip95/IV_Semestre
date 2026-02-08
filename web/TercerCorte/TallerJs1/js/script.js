var v1 = "Una cadena cualquira";
function use_var() {
  let v1 = 5;

  alert(v1);
}

function set_input(field_id){
  let input = document.getElementById(field_id);
  input.value = v1;
}

function add_element(element, string) {
  element.innerHTML += string;
}

function dummy(divIndex){
  alert(divIndex);
}

var aCount = 0;
var rowCount = 0;

function add_data_row() {

  
  let container = document.getElementById('new-container');

  let div = document.createElement('div');
  
  div.setAttribute('class', 'data')
  div.setAttribute('id', 'row' + rowCount);
  

  let lbname = document.createElement('label');
  lbname.innerText = 'Nombre: ';

  let input = document.createElement('input');
  input.setAttribute('id', 'name-'+rowCount)
  input.setAttribute('name', 'name[]')

  let lbname1 = document.createElement('label');
  lbname1.innerText = 'Apellido: ';

  let input1 = document.createElement('input');
  input1.setAttribute('id', 'lastname-'+rowCount)
  input1.setAttribute('lastname', 'lastname[]')

  let lbname2 = document.createElement('label');
  lbname2.innerText = 'Direccion: ';

  let input2 = document.createElement('input');
  input2.setAttribute('id', 'adress-'+rowCount)
  input2.setAttribute('adress', 'adress[]')

  let lbname3 = document.createElement('label');
  lbname3.innerText = 'Teléfono: ';

  let input3 = document.createElement('input');
  input3.setAttribute('type','number')
  input3.setAttribute('id', 'adress-'+rowCount)
  input3.setAttribute('adress', 'adress[]')

  let btnBorrar =  document.createElement('input');
  btnBorrar.setAttribute('type', 'button');
  btnBorrar.setAttribute('value', 'Borrar Fila');
  btnBorrar.setAttribute('counter', rowCount);

  
  btnBorrar.addEventListener('click', (event) => {
    let rowDiv = event.target.parentNode; // El div padre que contiene el boton
    rowDiv.remove(); //Remueve toda la fila del div
  });
  
  rowCount++;
  div.appendChild(lbname);
  div.appendChild(input);
  div.appendChild(lbname1);
  div.appendChild(input1);
  div.appendChild(lbname2);
  div.appendChild(input2);
  div.appendChild(lbname3);
  div.appendChild(input3);
  div.appendChild(btnBorrar);
  container.appendChild(div);

}

//alert(v1);

//v1 = 3;

//alert(v1);

//v1 = 3.141596;

//alert(v1);

document.addEventListener("DOMContentLoaded", (event) => {

  set_input('field');
  let input2 = document.getElementById('field2');
  document.getElementById('btn2').addEventListener('click', (event) => {
    let input1 = document.getElementById('field').value;
    input2.value = input1;
  });

  let btn1 = document.getElementById('btn1');

  btn1.addEventListener('mouseover', (event) => {
    alert('Mouse sobre el btn1');
  });

  let addBtn = document.getElementById('add-btn');

  addBtn.addEventListener('click', (event) => {
    let container = document.getElementById('new-container');
    
    let p = '<p>Hola</p>';
    
    //add_element(container, p); 
    container.innerHTML += p;
  });

  let addBtn2 = document.getElementById('add-btn2');
  addBtn2.addEventListener('click', (event) => {
    let container = document.getElementById('new-container');
    
    let a = document.createElement('a');
    a.setAttribute('href', '#');
    a.setAttribute('id', 'a-'+ aCount);
    a.innerText = "De Click! ("+aCount+")";
    let br = document.createElement('br');

    aCount++;

    container.appendChild(br);
    container.appendChild(a);
  });

  let addBtn3 = document.getElementById('add-btn3');
  addBtn3.addEventListener('click', (event) => {
    
    let id = document.getElementById('a-count').value;

    document.getElementById('a-'+id).remove();
    
  });

  document.getElementById('add-btn4').addEventListener('click', (event) => {
    add_data_row();
  });





  window.addEventListener("resize", (event) => {
  
    let input2 = document.getElementById('field2');

    input2.value= window.innerHeight;
  });
});

