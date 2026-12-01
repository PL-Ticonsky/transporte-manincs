'use strict';
const $ = id => document.getElementById(id);
const PAGE = 50;
let authorization = '', pendingCedula = '', identity = null, catalog = [], selected = null;
let rows = [], offset = 0, editing = null, intent = null, loadSerial = 0, currentView = 'cases';
let tray = 'all', sortField = null, sortDirection = 1, zoom = 1, taskEntity = null;
const names = {
  usuario:'Mi perfil y usuarios', telefono:'Teléfonos', sudo:'Administración técnica', analista:'Analistas',
  admin:'Administradores', gerente:'Gerentes', conductor:'Conductores', propietario:'Propietarios',
  gestor_rutas:'Gestores de rutas', solicitud:'Solicitudes', cotizacion_solicitud:'Cotizaciones',
  tipo_carga:'Tipos de carga', pago_proveedor:'Pagos de proveedores', bodega:'Bodegas', proveedor:'Proveedores',
  ruta:'Rutas', ruta_segmento:'Segmentos de ruta', manifiesto:'Manifiestos', tractocamion:'Tractocamiones',
  semirremolque:'Semirremolques', salario_base:'Salarios base', arriendo_tractocamion:'Arriendos de tractocamión',
  arriendo_semirremolque:'Arriendos de semirremolque', liquidacion_conductor:'Liquidaciones de conductor',
  liquidacion_tractocamion:'Liquidaciones de tractocamión', liquidacion_semirremolque:'Liquidaciones de semirremolque', multa:'Multas'
};
const fieldNames = {
  cedula:'Cédula', nombres:'Nombres', apellidos:'Apellidos', direccion:'Dirección', correo:'Correo electrónico',
  activo:'Activo', activa:'Activa', placa:'Placa', marca:'Marca', modelo:'Modelo', anioFabricacion:'Año de fabricación',
  cedulaPropietario:'Cédula del propietario', cedulaConductor:'Cédula del conductor', cedulaAdmin:'Cédula del administrador',
  cedulaAnalista:'Cédula del analista', cedulaGerente:'Cédula del gerente', idSolicitud:'N.º solicitud',
  idCotizacion:'N.º cotización', idManifiesto:'N.º manifiesto', idPagoProveedor:'N.º pago', idRuta:'N.º ruta',
  idBodegaOrigen:'Bodega de origen', idMunicipioDestino:'Municipio de destino', idMunicipioOrigen:'Municipio de origen',
  idTipoCarga:'Tipo de carga', pesoCargaKg:'Peso de la carga (kg)', descripcionMercancia:'Descripción de la mercancía',
  fechaCreacion:'Fecha de creación', fechaRegistro:'Fecha de registro', fechaInicio:'Inicio del viaje',
  fechaFinalizacion:'Finalización del viaje', fechaPago:'Fecha de pago', numeroLicenciaTransito:'Licencia de tránsito',
  estadoSolicitud:'Estado', estadoCotizacion:'Estado', estadoManifiesto:'Estado', estadoPago:'Estado del pago',
  estadoOperativo:'Estado operativo', estadoRuta:'Estado de la ruta', valorTotal:'Valor total',
  tarifaKgKm:'Tarifa por kg y km', pesoCotizadoKg:'Peso cotizado (kg)', distanciaEstimadaKm:'Distancia estimada (km)',
  duracionEstimadaHoras:'Duración estimada (horas)', valorComision:'Comisión', valorFinal:'Valor final',
  porcentajeConductor:'Porcentaje del conductor', porcentajePropietario:'Porcentaje del propietario',
  datosAnteriores:'Datos anteriores', datosNuevos:'Datos nuevos', cedulaResponsable:'Responsable',
  idAuditoria:'N.º evento', idRegistro:'Registro', fechaOperacion:'Fecha del cambio'
};
const roleNames = {sudo:'Administración técnica',admin:'Administrador',analista:'Analista',gerente:'Gerente',conductor:'Conductor',propietario:'Propietario',gestor_rutas:'Gestor de rutas',administracion_tecnica:'Administración técnica'};
const label = value => fieldNames[value] || String(value).replace(/([a-z0-9])([A-Z])/g,'$1 $2').replaceAll('_',' ').replace(/^./,c=>c.toUpperCase());
const title = entity => names[entity.tabla] || (entity.soloLectura ? 'Auditoría · '+label(entity.tabla.slice(6)) : label(entity.tabla));
const available = entity => Object.values(entity.permisos).some(Boolean);
const caseTables = new Set(['solicitud','cotizacion_solicitud','pago_proveedor','manifiesto','liquidacion_conductor','liquidacion_tractocamion','liquidacion_semirremolque']);
const completed = new Set(['finalizado','finalizada','pagado','pagada','realizado','aceptada']);
const cancelled = new Set(['cancelado','cancelada','rechazada','rechazado','vencida','vencido','anulada','inactivo','inactiva','suspendido']);
if (location.protocol === 'file:') $('runtime-note').classList.remove('hidden');

function notice(text, error=false) {
  $('notice').textContent = text;
  $('notice').classList.toggle('hidden', !text);
  $('notice').classList.toggle('error', error);
}
async function api(path, options={}) {
  if (location.protocol === 'file:') throw new Error('Para iniciar sesión, abre la aplicación desde http://127.0.0.1:8080/ con la API en ejecución.');
  let response;
  try { response = await fetch(path,{...options, cache:'no-store', headers:{Authorization:authorization,'Content-Type':'application/json',...(options.headers||{})}}); }
  catch { throw new Error('No se pudo conectar con la aplicación. Comprueba que la API esté en ejecución e inténtalo otra vez.'); }
  const text = await response.text();
  let data;
  try { data = text ? JSON.parse(text) : null; } catch { data = {error:'No fue posible leer la respuesta del servidor.'}; }
  if (!response.ok) {
    if (response.status===401 && identity) logout();
    throw new Error(data?.error || `No se pudo completar la operación (${response.status}).`);
  }
  return data;
}
function passwordVisibility(show=false) {
  $('password').type = show ? 'text' : 'password';
  $('toggle-password').textContent = show ? 'Ocultar' : 'Mostrar';
  $('toggle-password').setAttribute('aria-pressed',String(show));
  $('toggle-password').setAttribute('aria-label',show?'Ocultar contraseña':'Mostrar contraseña');
}
$('identity-form').onsubmit = event => {
  event.preventDefault();
  const cedula = $('cedula').value.trim();
  if (!/^[0-9]{1,10}$/.test(cedula)) { $('identity-error').textContent='Escribe una cédula válida, solo con números.'; return; }
  pendingCedula = cedula;
  $('identity-error').textContent='';
  $('pending-identity').textContent=cedula;
  $('login-form').elements.usuario.value=cedula;
  $('identity-screen').classList.add('hidden');
  $('password-screen').classList.remove('hidden');
  $('password').focus();
};
$('change-identity').onclick = () => {
  authorization=''; pendingCedula='';
  $('login-form').reset(); $('login-error').textContent=''; passwordVisibility();
  $('password-screen').classList.add('hidden'); $('identity-screen').classList.remove('hidden'); $('cedula').focus();
};
$('toggle-password').onclick=()=>passwordVisibility($('password').type==='password');
$('login-form').onsubmit = async event => {
  event.preventDefault();
  if (!pendingCedula) return $('change-identity').click();
  const button = event.currentTarget.querySelector('button[type="submit"]');
  button.disabled=true; $('change-identity').disabled=true; button.firstChild.textContent='Verificando… '; $('login-error').textContent='';
  const bytes=new TextEncoder().encode(`${pendingCedula}:${$('password').value}`);
  authorization='Basic '+btoa(Array.from(bytes,b=>String.fromCharCode(b)).join(''));
  try {
    const user=await api('/api/sesion');
    const resources=await api('/api/catalogo');
    identity=user; catalog=resources;
    $('identity-name').textContent=identity.nombre;
    $('identity-role').textContent=identity.roles.map(role=>roleNames[role]||label(role)).join(' · ')||'Usuario';
    $('identity-avatar').textContent=identity.nombre.split(/\s+/).filter(Boolean).slice(0,2).map(s=>s[0]).join('').toUpperCase();
    $('login').classList.add('hidden'); $('workspace').classList.remove('hidden');
    $('login-form').reset(); $('identity-form').reset(); pendingCedula=''; passwordVisibility();
    $('search').value='';
    renderNavigation(); renderEndpoints(); renderMapAccess();
    const home=homeEntity();
    if (home) await select(home); else { setView('endpoints'); notice('Tu cuenta no tiene módulos de consulta habilitados.'); }
  } catch(error) {
    authorization=''; identity=null; catalog=[]; $('login-error').textContent=error.message;
    $('password').value=''; $('password').focus();
  } finally { button.disabled=false; $('change-identity').disabled=false; button.firstChild.textContent='Ingresar a mi espacio '; }
};
function logout() {
  authorization=''; pendingCedula=''; identity=null; catalog=[]; selected=null; rows=[]; editing=null; intent=null; taskEntity=null; loadSerial++;
  $('records').replaceChildren(); $('fields').replaceChildren(); $('navigation').replaceChildren(); $('endpoint-list').replaceChildren();
  $('record-search').value=''; $('search').value=''; $('editor').close();
  $('workspace').classList.add('hidden'); $('login').classList.remove('hidden');
  $('identity-form').reset(); $('login-form').reset(); $('login-error').textContent=''; passwordVisibility();
  $('password-screen').classList.add('hidden'); $('identity-screen').classList.remove('hidden');
  $('pending-identity').textContent=''; $('task-title').textContent='Selecciona una etapa'; $('task-description').textContent='El mapa conecta las actividades comerciales, operativas y financieras.'; $('task-methods').replaceChildren(); $('task-open').classList.add('hidden'); for(const node of document.querySelectorAll('.map-task'))node.classList.remove('chosen'); notice(''); $('cedula').focus();
}
$('logout').onclick=logout;
function homeEntity() {
  const priorities={gerente:['solicitud','bodega'],analista:['cotizacion_solicitud','solicitud'],admin:['manifiesto'],conductor:['manifiesto'],propietario:['tractocamion'],gestor_rutas:['ruta'],sudo:['audit_usuario']};
  for (const role of identity?.roles||[]) for (const table of priorities[role]||[]) {
    const entity=catalog.find(e=>e.tabla===table&&e.permisos.consultar); if(entity)return entity;
  }
  return catalog.find(e=>e.permisos.consultar);
}
$('my-inbox').onclick=()=>{ const entity=homeEntity(); if(entity)select(entity); };
function renderNavigation() {
  const nav=$('navigation'),term=$('search').value.toLocaleLowerCase(); nav.replaceChildren();
  const areas={comercial:'Gestión comercial',operacion:'Operación',flota:'Flota y equipos',finanzas:'Finanzas',identidad:'Mi cuenta y personas',territorio:'Territorio',auditoria:'Auditoría'};
  for (const [area,name] of Object.entries(areas)) {
    const entities=catalog.filter(e=>e.area===area&&e.permisos.consultar&&title(e).toLocaleLowerCase().includes(term));
    if(!entities.length)continue;
    const heading=document.createElement('h3');heading.textContent=name;nav.append(heading);
    for(const entity of entities){const button=document.createElement('button');button.type='button';button.textContent=title(entity);button.setAttribute('aria-label',title(entity));button.classList.toggle('active',selected?.tabla===entity.tabla);button.onclick=()=>select(entity);nav.append(button);}
  }
}
$('search').oninput=renderNavigation;
function setView(view) {
  currentView=view;
  for(const name of ['cases','process','endpoints']) $(name+'-view').classList.toggle('hidden',name!==view);
  for(const button of document.querySelectorAll('[data-view]')) { const active=button.dataset.view===view;button.classList.toggle('active',active);button.setAttribute('aria-pressed',String(active)); }
  $('breadcrumb-view').textContent=({cases:'Mi trabajo',process:'Mapa del proceso',endpoints:'Mis endpoints'})[view];
  $('breadcrumb-entity').textContent=view==='cases'&&selected?title(selected):'';
  if(view==='process')requestAnimationFrame(fitMap);
}
for(const button of document.querySelectorAll('[data-view]'))button.onclick=()=>setView(button.dataset.view);
async function select(entity) {
  if(!entity?.permisos.consultar) return;
  selected=entity;offset=0;editing=null;intent=null;tray='all';sortField=null;$('record-search').value='';$('editor').close();
  $('title').textContent=title(entity); $('area').textContent=entity.soloLectura?'HISTORIAL DE CAMBIOS':'BANDEJA DE TRABAJO';
  $('subtitle').textContent=entity.soloLectura?'Consulta los cambios registrados automáticamente en la base de datos.':'Registros visibles para tu cuenta. Abre un registro para consultar sus detalles o continuar trabajando.';
  $('new-record').classList.toggle('hidden',!entity.permisos.crear);
  $('grid-label').textContent=title(entity);
  $('permissions-label').textContent=entity.soloLectura?'Solo lectura':entity.permisos.actualizar?'Consulta y edición':'Consulta';
  $('workflow-tabs').classList.toggle('hidden',!caseTables.has(entity.tabla));
  renderNavigation();setView('cases');await load();
}
async function load() {
  if(!selected)return;
  const entity=selected,serial=++loadSerial; notice('Cargando registros…');$('refresh').disabled=true;
  try { const data=await api(`${entity.ruta}?limite=${PAGE}&desplazamiento=${offset}`);if(serial!==loadSerial||selected!==entity)return;rows=data;renderRows();notice(''); }
  catch(error){if(serial!==loadSerial)return;rows=[];renderRows();notice(error.message,true);}
  finally {if(serial===loadSerial)$('refresh').disabled=false;}
}
$('refresh').onclick=load;
$('previous').onclick=()=>{offset=Math.max(0,offset-PAGE);load();};
$('next').onclick=()=>{offset+=PAGE;load();};
function stateOf(row) {
  const stateField=selected.campos.find(f=>f.nombre.startsWith('estado'));
  return stateField&&row[stateField.nombre]!=null?String(row[stateField.nombre]).trim().toLowerCase():'';
}
function statusClass(state){return completed.has(state)?'done':cancelled.has(state)?'cancelled':'pending';}
function filteredRows() {
  const term=$('record-search').value.trim().toLocaleLowerCase();
  const visible=rows.filter(row=>(tray==='all'||(tray==='done'?completed.has(stateOf(row)):!completed.has(stateOf(row))&&!cancelled.has(stateOf(row))))&&(!term||Object.values(row).some(v=>v!=null&&String(v).toLocaleLowerCase().includes(term))));
  if(sortField)visible.sort((a,b)=>{const x=a[sortField],y=b[sortField];return sortDirection*(typeof x==='number'&&typeof y==='number'?x-y:String(x??'').localeCompare(String(y??''),'es',{numeric:true}));});
  return visible;
}
function display(value) {
  if(value==null||value==='')return '—';
  if(typeof value==='boolean')return value?'Sí':'No';
  const text=String(value);return text.length>85?text.slice(0,82)+'…':text;
}
$('record-search').oninput=renderRows;
for(const button of document.querySelectorAll('[data-filter]'))button.onclick=()=>{tray=button.dataset.filter;renderRows();};
function renderRows() {
  if(!selected)return;
  const head=$('columns'),body=$('records');head.replaceChildren();body.replaceChildren();
  const fields=selected.campos.slice(0,6),state=selected.campos.find(f=>f.nombre.startsWith('estado'));
  if(state&&!fields.includes(state))fields.push(state);
  const heading=document.createElement('tr');
  for(const field of fields){const th=document.createElement('th'),button=document.createElement('button');button.type='button';button.textContent=label(field.nombre)+(sortField===field.nombre?(sortDirection===1?' ↑':' ↓'):'');button.onclick=()=>{if(sortField===field.nombre)sortDirection*=-1;else{sortField=field.nombre;sortDirection=1;}renderRows();};th.append(button);heading.append(th);}
  const actions=document.createElement('th');actions.textContent='Acciones';heading.append(actions);head.append(heading);
  const visible=filteredRows();
  for(const row of visible){const tr=document.createElement('tr');for(const field of fields){const td=document.createElement('td');if(field.nombre.startsWith('estado')&&row[field.nombre]){const badge=document.createElement('span');badge.className='status '+statusClass(String(row[field.nombre]).toLowerCase());badge.textContent=label(String(row[field.nombre]).toLowerCase());td.append(badge);}else td.textContent=display(row[field.nombre]);tr.append(td);}const td=document.createElement('td'),buttons=document.createElement('div');buttons.className='actions';const open=document.createElement('button');open.type='button';open.className='secondary';open.textContent=selected.permisos.actualizar?'Abrir / editar':'Ver detalle';open.onclick=()=>openEditor(row);buttons.append(open);if(selected.permisos.eliminar){const removeButton=document.createElement('button');removeButton.type='button';removeButton.className='secondary';removeButton.textContent='Eliminar';removeButton.onclick=()=>remove(row);buttons.append(removeButton);}td.append(buttons);tr.append(td);body.append(tr);}
  if(!visible.length){const tr=document.createElement('tr'),td=document.createElement('td');td.colSpan=fields.length+1;td.className='empty';const strong=document.createElement('strong');strong.textContent=rows.length?'No encontramos coincidencias':'Tu bandeja está vacía';td.append(strong,document.createTextNode(rows.length?'Prueba otro filtro o una búsqueda diferente.':'Aquí aparecerán los registros que tengas disponibles.'));tr.append(td);body.append(tr);}
  $('count').textContent=`${visible.length} ${visible.length===1?'registro visible':'registros visibles'} · Página ${Math.floor(offset/PAGE)+1}`;
  $('total-count').textContent=rows.length;$('pending-count').textContent=rows.filter(r=>!completed.has(stateOf(r))&&!cancelled.has(stateOf(r))).length;$('done-count').textContent=rows.filter(r=>completed.has(stateOf(r))).length;
  for(const button of document.querySelectorAll('[data-filter]')){const active=button.dataset.filter===tray;button.classList.toggle('active',active);button.setAttribute('aria-pressed',String(active));}
  $('previous').disabled=offset===0;$('next').disabled=rows.length<PAGE;
}
function keyPath(row){return selected.ruta+'/'+selected.claves.map(k=>encodeURIComponent(String(row[k]))).join('/');}
$('new-record').onclick=()=>openEditor(null);
function openEditor(row) {
  editing=row;intent=null;$('editor-error').textContent='';
  const readonly=selected.soloLectura||!!row&&!selected.permisos.actualizar;
  $('editor-title').textContent=row?'Detalle del registro':'Nuevo registro';$('editor-eyebrow').textContent=title(selected);
  $('fields').replaceChildren();
  for(const field of selected.campos){const element=document.createElement('label');element.textContent=label(field.nombre);let input;
    if(field.tipo==='Boolean'){input=document.createElement('select');for(const [value,text] of [['','Sin definir'],['true','Sí'],['false','No']]){const option=document.createElement('option');option.value=value;option.textContent=text;input.append(option);}}
    else if(field.nombre.startsWith('datos')||['observaciones','descripcionMercancia','geometriaJson'].includes(field.nombre))input=document.createElement('textarea');
    else {input=document.createElement('input');input.type=field.tipo==='LocalDate'?'date':'text';if(field.tipo==='BigDecimal'||field.tipo==='Integer')input.inputMode='decimal';if(field.tipo==='OffsetDateTime')input.placeholder='2026-11-30T08:00:00-05:00';}
    input.name=field.nombre;input.value=row?.[field.nombre]==null?'':String(row[field.nombre]);
    const computed=['valorTotal','valorComision','valorFinal','pesoCotizadoKg'].includes(field.nombre)||(selected.tabla.startsWith('liquidacion_')&&['valorBase','valorBaseCarga'].includes(field.nombre));
    const column=field.nombre.replace(/([a-z0-9])([A-Z])/g,'$1_$2').toLowerCase();
    input.disabled=readonly||field.generado||computed||!!row&&(selected.claves.includes(field.nombre)||['fechaCreacion','fechaRegistro'].includes(field.nombre)||!selected.columnasActualizables.includes(column));
    if(!row&&['cedulaAnalista','cedulaAdmin'].includes(field.nombre)&&!identity.tecnico)input.value=identity.cedula;
    if(!row&&!input.disabled&&selected.claves.includes(field.nombre))input.required=true;
    element.append(input);if(computed){const hint=document.createElement('small');hint.className='field-help';hint.textContent='Calculado por el servidor';element.append(hint);}
    $('fields').append(element);
  }
  $('save').classList.toggle('hidden',readonly);if(!$('editor').open)$('editor').showModal();
}
$('editor').addEventListener('click',event=>{if(event.target===$('editor')){const r=$('editor').getBoundingClientRect();if(event.clientX<r.left||event.clientX>r.right||event.clientY<r.top||event.clientY>r.bottom)$('editor').close();}});
$('record-form').onsubmit=async event=>{
  event.preventDefault();if(!selected)return;
  const button=$('save');button.disabled=true;$('editor-error').textContent='';
  try {const row={};for(const field of selected.campos){const input=event.currentTarget.elements.namedItem(field.nombre);if(field.generado&&!editing)continue;const value=input.value.trim();if(field.tipo==='Integer'&&value!==''&&!Number.isInteger(Number(value)))throw new Error(`El campo ${label(field.nombre)} debe ser un número entero.`);row[field.nombre]=value===''?null:field.tipo==='Boolean'?value==='true':field.tipo==='Integer'?Number(value):value;}
    const body=JSON.stringify(row),signature=selected.ruta+'\n'+body;if(!intent||intent.signature!==signature)intent={signature,key:crypto.randomUUID()};
    await api(editing?keyPath(editing):selected.ruta,{method:editing?'PUT':'POST',headers:editing?{}:{'Idempotency-Key':intent.key},body});
    $('editor').close();intent=null;await load();notice('Registro guardado.');
  } catch(error){$('editor-error').textContent=error.message;}finally{button.disabled=false;}
};
async function remove(row){if(!confirm('¿Eliminar este registro? Esta acción no se puede deshacer y los registros relacionados pueden impedirla.'))return;try{await api(keyPath(row),{method:'DELETE'});await load();notice('Registro eliminado.');}catch(error){notice(error.message,true);}}

function operations(entity){const key=entity.claves.length===1?'/{id}':entity.claves.map(k=>'/{'+k+'}').join('');const list=[];if(entity.permisos.consultar){list.push(['GET',entity.ruta,'Listar registros']);list.push(['GET',entity.ruta+key,'Consultar un registro']);}if(entity.permisos.crear)list.push(['POST',entity.ruta,'Crear']);if(entity.permisos.actualizar)list.push(['PUT',entity.ruta+key,'Actualizar']);if(entity.permisos.eliminar)list.push(['DELETE',entity.ruta+key,'Eliminar']);return list;}
function methodLine(method,path,description){const line=document.createElement('div'),badge=document.createElement('span'),code=document.createElement('code');badge.className='method '+method.toLowerCase();badge.textContent=method;code.textContent=path;line.title=description||'';line.append(badge,code);return line;}
function renderEndpoints(){const container=$('endpoint-list');container.replaceChildren();let count=2;
  const session=document.createElement('article');session.className='endpoint-card';const heading=document.createElement('h2');heading.textContent='Mi sesión';const description=document.createElement('p');description.className='muted';description.textContent='Identidad y permisos de la conexión autenticada.';const methods=document.createElement('div');methods.className='method-list';methods.append(methodLine('GET','/api/sesion'),methodLine('GET','/api/catalogo'));session.append(heading,description,methods);container.append(session);
  for(const entity of catalog.filter(available)){const card=document.createElement('article');card.className='endpoint-card';const h=document.createElement('h2');h.textContent=title(entity);const description=document.createElement('p');description.className='muted';description.textContent=entity.soloLectura?'Historial de solo lectura':'Operaciones autorizadas para esta cuenta';const methods=document.createElement('div');methods.className='method-list';for(const [method,path,text] of operations(entity)){count++;const line=methodLine(method,path,text);if(method==='GET'&&path===entity.ruta){const button=document.createElement('button');button.type='button';button.className='secondary';button.textContent='Consultar';button.onclick=()=>select(entity);line.append(button);}methods.append(line);}card.append(h,description,methods);container.append(card);}
  const requests=catalog.find(e=>e.tabla==='solicitud'),quotes=catalog.find(e=>e.tabla==='cotizacion_solicitud');
  if(requests?.permisos.crear&&quotes?.permisos.crear&&(identity.tecnico||identity.roles.includes('analista'))){const card=document.createElement('article');card.className='endpoint-card';const h=document.createElement('h2');h.textContent='Solicitud con cotización';const p=document.createElement('p');p.className='muted';p.textContent='Alta conjunta: ambas operaciones se confirman o se revierten.';const methods=document.createElement('div');methods.className='method-list';methods.append(methodLine('POST','/solicitudes/con-cotizacion'));card.append(h,p,methods);container.append(card);count++;}
  $('endpoint-count').textContent=count+' operaciones disponibles';
  const transactions=[['Altas, cambios y eliminaciones','Cada modificación se valida y se guarda dentro de una transacción.'],['Solicitud + cotización','Si falla la cotización, también se revierte la solicitud.'],['Asignación de manifiestos','Valida pago, conductor, equipos, capacidad, refrigeración y ocupación.'],['Generación de liquidaciones','Exige el cierre del manifiesto y calcula comisión, descuentos y total.'],['Cambios en recursos activos','Protege las condiciones de los recursos que ya participan en viajes.'],['Altas sin duplicados','Una misma clave de operación devuelve el resultado anterior, sin repetir el alta.']];
  $('transaction-list').replaceChildren();for(const [name,text] of transactions){const article=document.createElement('article'),h=document.createElement('h3'),p=document.createElement('p');h.textContent=name;p.textContent=text;article.append(h,p);$('transaction-list').append(article);}
}
const taskDescriptions={solicitud:'El gerente registra la carga, el origen y el destino de la solicitud.',cotizacion_solicitud:'El analista define tarifa y distancia. El servidor calcula el total de la cotización.',pago_proveedor:'Se registra el pago de una cotización aceptada. La escritura depende de los permisos de la cuenta.',manifiesto:'El administrador verifica el pago y asigna conductor, equipos y ruta. Después registra el cierre del viaje.',liquidacion_conductor:'Con el manifiesto finalizado, se calculan las liquidaciones de conductor y propietarios.'};
function renderMapAccess(){for(const node of document.querySelectorAll('.map-task')){const entity=catalog.find(e=>e.tabla===node.dataset.resource);node.classList.toggle('restricted',!entity?.permisos.consultar);node.onclick=()=>chooseTask(node,entity);node.onkeydown=event=>{if(event.key==='Enter'||event.key===' '){event.preventDefault();chooseTask(node,entity);}};}}
function chooseTask(node,entity){for(const task of document.querySelectorAll('.map-task'))task.classList.toggle('chosen',task===node);taskEntity=entity;$('task-title').textContent=entity?title(entity):'Etapa del proceso';$('task-description').textContent=taskDescriptions[node.dataset.resource]||'';$('task-methods').replaceChildren();if(entity&&available(entity)){for(const [method,path] of operations(entity))$('task-methods').append(methodLine(method,path));}else{const p=document.createElement('p');p.className='field-help';p.textContent='Tu cuenta no tiene operaciones habilitadas para esta etapa.';$('task-methods').append(p);}$('task-open').classList.toggle('hidden',!entity?.permisos.consultar);}
$('task-open').onclick=()=>{if(taskEntity)select(taskEntity);};
function setZoom(value){zoom=Math.min(1.6,Math.max(.35,value));$('process-map').setAttribute('width',String(1180*zoom));$('process-map').setAttribute('height',String(570*zoom));$('zoom-label').textContent=Math.round(zoom*100)+' %';}
function fitMap(){if(currentView==='process')setZoom(Math.min(1,($('map-scroll').clientWidth-28)/1180));}
$('zoom-in').onclick=()=>setZoom(zoom+.15);$('zoom-out').onclick=()=>setZoom(zoom-.15);$('zoom-fit').onclick=fitMap;
