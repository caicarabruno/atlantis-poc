resource "random_id" "demo" {
  byte_length = 4
}

resource "local_file" "demo" {
  filename = "demo-output.txt"
  content  = "hello from atlantis: ${random_id.demo.hex}"
}
