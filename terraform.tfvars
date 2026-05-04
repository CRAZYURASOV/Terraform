cloud_id  = "b1g5b020anchqspg6qul"
folder_id = "b1g1edf7459enk280min"

service_account_key_file = "./key.json"

zone = "ru-central1-b"

ssh_public_key_path = "~/.ssh/yc_tf.pub"
vm_user             = "ubuntu"

ssh_access = {
  rule_name = "ssh-from-my-ip"
  ip        = "95.163.176.150/32"
}

pg_password = "3658902005"