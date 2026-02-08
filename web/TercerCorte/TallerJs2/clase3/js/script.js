function get_data(data_type) {

  const requestOptions = {
    method: "GET",
    redirect: "follow"
  };

  let base_url = "https://proyectomonitoreo.deibioctavio.com/api/getFileListByExtension_json/";
  
  fetch(base_url + data_type, requestOptions)
    .then((response) => response.text())
    .then((result) =>  show_data(result))
    .catch((error) => manage_error(error));

}


document.addEventListener("DOMContentLoaded", (event) => {
  
  document.getElementById('show_data_btn').addEventListener("click", (event) => {
    let type = document.getElementById('type').value;
    get_data(type);
  });


});

function show_data(data) {

  let container = document.getElementById('container');
  container.innerHTML = ''; // Clear previous content

  let json = JSON.parse(data)
  console.log(json);

  json.data.forEach((element) => add_html_element(element));
}

function add_html_element(element){

  let container = document.getElementById('container');

  let elementDiv = document.createElement('div');
  elementDiv.setAttribute('class', 'element-container');
  elementDiv.style.border = "3px solid #ff75df";
  elementDiv.style.borderRadius = "30px";
  elementDiv.style.padding = "30px";
  elementDiv.style.margin = "20px";
  elementDiv.style.display = "flex";
  elementDiv.style.flexWrap = "wrap";
  elementDiv.style.gap = "15px";
  elementDiv.style.alignItems = "center";
  elementDiv.style.backgroundColor = "#ffebfa";

  // Logo (image)
  let logoDiv = document.createElement('div');
  logoDiv.style.flex = "0 0 120px";
  let logoImg = document.createElement('img');
  logoImg.src = element.logo;
  logoImg.alt = element.tittle + " logo";
  logoImg.style.width = "100px";
  logoImg.style.height = "auto";
  logoDiv.appendChild(logoImg);
  elementDiv.appendChild(logoDiv);

  // Fields container
  let fieldsDiv = document.createElement('div');
  fieldsDiv.style.display = "flex";
  fieldsDiv.style.flexWrap = "wrap";
  fieldsDiv.style.gap = "20px";
  fieldsDiv.style.flex = "1";

  // Helper function to create label and value pair
  function createField(labelText, valueText) {
    let fieldDiv = document.createElement('div');
    fieldDiv.style.display = "flex";
    fieldDiv.style.flexDirection = "column";

    let label = document.createElement('label');
    label.textContent = labelText;
    label.style.fontWeight = "bold";
    label.style.marginBottom = "3px";
    label.style.color ="#b9008e";

    let value = document.createElement('input');
    value.type = "text";
    value.value = valueText;
    value.readOnly = true;
    value.style.border = "2px solid #ccc";
    value.style.borderRadius = "4px";
    value.style.padding = "4px 6px";
    value.style.backgroundColor = "#ffe1f8";
    value.style.color = "#8e006d";
    value.style.borderColor = "#ff75df";

    fieldDiv.appendChild(label);
    fieldDiv.appendChild(value);

    return fieldDiv;
  }

  fieldsDiv.appendChild(createField("ID", element.id));
  fieldsDiv.appendChild(createField("Title", element.tittle));
  fieldsDiv.appendChild(createField("Description", element.description));
  fieldsDiv.appendChild(createField("Extension", element.extension));
  fieldsDiv.appendChild(createField("Path", element.path));
  fieldsDiv.appendChild(createField("Size", element.size));
  fieldsDiv.appendChild(createField("Version", element.version));
  fieldsDiv.appendChild(createField("Created At", element.created_at));
  fieldsDiv.appendChild(createField("Updated At", element.updated_at));

  // Source Name as link
  let sourceDiv = document.createElement('div');
  sourceDiv.style.display = "flex";
  sourceDiv.style.flexDirection = "column";
  sourceDiv.style.minWidth = "150px";

  let sourceLabel = document.createElement('label');
  sourceLabel.textContent = "Source";
  sourceLabel.style.fontWeight = "bold";
  sourceLabel.style.marginBottom = "3px";

  let sourceLink = document.createElement('a');
  sourceLink.href = element.source_name;
  sourceLink.textContent = element.source_name;

  sourceDiv.appendChild(sourceLabel);
  sourceDiv.appendChild(sourceLink);

  fieldsDiv.appendChild(sourceDiv);

  elementDiv.appendChild(fieldsDiv);

  container.appendChild(elementDiv);
}

function manage_error(response) {
  
}
