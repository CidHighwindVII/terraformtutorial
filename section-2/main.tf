provider "aws" {
    region = "us-west-2"
    // access_key = "your_access" // This is a "no-no", use aws cli
    // secret_key = "your_secret" // This is a "no-no", use aws cli
}

resource "aws_pvc" "mypvc" {
    cidr_block = "10.0.0.0/16"
}

// export AWS_ACCESS_KEY_ID=    Windows
// setx AWS_SECRET_KEY_ID=      Mac

// AWS CLI is more secure, it creates an hidden folder in the repository with the keys
// Can also use Vault Provider


