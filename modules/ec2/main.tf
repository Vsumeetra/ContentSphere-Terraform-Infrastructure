resource "aws_instance" "this" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = true

  user_data_replace_on_change = true

  user_data = <<-USERDATA
    #!/bin/bash
    set -e

    apt-get update -y
    DEBIAN_FRONTEND=noninteractive apt-get install -y nginx

    cat > /var/www/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>ContentSphere</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          background: #eef4ff;
          margin: 0;
          padding: 40px 15px;
          color: #172b4d;
        }
        .container {
          max-width: 700px;
          margin: auto;
          background: white;
          padding: 30px;
          border-radius: 14px;
          box-shadow: 0 5px 25px #0001;
        }
        h1 { color: #003b84; }
        textarea {
          width: 100%;
          min-height: 120px;
          box-sizing: border-box;
          padding: 12px;
          margin: 12px 0;
        }
        button {
          background: #003b84;
          color: white;
          border: 0;
          padding: 12px 20px;
          border-radius: 6px;
          cursor: pointer;
        }
        .result {
          margin-top: 18px;
          padding: 15px;
          background: #eef4ff;
          border-radius: 8px;
        }
        .details { line-height: 1.8; }
      </style>
    </head>
    <body>
      <div class="container">
        <h1>ContentSphere</h1>
        <h2>Infrastructure as Code Deployment</h2>

        <div class="details">
          <p><b>Student Name:</b> ${var.student_name}</p>
          <p><b>Batch Code:</b> ${var.batch_code}</p>
          <p><b>AWS Region:</b> ${var.aws_region}</p>
          <p><b>Environment:</b> ${var.environment}</p>
        </div>

        <h3>Infrastructure Provisioned using Terraform</h3>

        <hr>
        <h2>Content Word Counter</h2>
        <p>Enter text below and count its words and characters.</p>

        <textarea id="content" placeholder="Type your content here..."></textarea>
        <br>
        <button onclick="countWords()">Count Words</button>

        <div class="result" id="result">
          Your result will appear here.
        </div>
      </div>

      <script>
        function countWords() {
          const text = document.getElementById("content").value;
          const trimmed = text.trim();
          const words = trimmed ? trimmed.split(/\s+/).length : 0;
          const characters = text.length;

          document.getElementById("result").innerHTML =
            "<b>Word Count:</b> " + words +
            "<br><b>Character Count:</b> " + characters;
        }
      </script>
    </body>
    </html>
    HTML

    systemctl enable nginx
    systemctl restart nginx
  USERDATA

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name    = "ContentSphere-EC2"
    Project = "ContentSphere"
  }
}

resource "aws_eip" "this" {
  domain = "vpc"

  tags = {
    Name = "ContentSphere-EIP"
  }
}

resource "aws_eip_association" "this" {
  instance_id   = aws_instance.this.id
  allocation_id = aws_eip.this.id
}
