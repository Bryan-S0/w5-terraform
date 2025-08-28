output "vpc1-id" {
    value = aws_vpc.vpc1.id
}

output "publi1-id" {
    value = aws_subnet.public1.id
}

output "public2-id" {
    value = aws_subnet.public2 
}