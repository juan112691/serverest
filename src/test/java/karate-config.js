function fn() {
  karate.configure('connectTimeout', 8000);
  karate.configure('readTimeout', 8000);

  var config = {
    baseUrl: 'https://serverest.dev',
    utils: karate.read('classpath:api/users/helpers/utils.js')
  };

  return config;
}