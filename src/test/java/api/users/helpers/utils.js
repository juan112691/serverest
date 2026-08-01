function fn() {
  var timestamp = new Date().getTime();
  var random = Math.floor(Math.random() * 1000);
  
  return {
    nome: 'Usuario Test ' + random,
    email: 'qa_' + timestamp + '_' + random + '@testmail.com',
    password: 'pass' + random,
    administrador: 'true'
  };
}