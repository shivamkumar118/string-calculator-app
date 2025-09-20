<script setup>
import StringCalculator from './components/StringCalculator.vue'
</script>

<template>
  <StringCalculator />
</template>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

html, body {
  height: 100%;
  width: 100%;
  overflow: hidden;
}

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  line-height: 1.6;
  color: #333;
}

#app {
  height: 100vh;
  width: 100vw;
  overflow: hidden;
}
</style>
