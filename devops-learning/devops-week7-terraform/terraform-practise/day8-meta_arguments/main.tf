# meta-arguments are special arguments that can be used with resources and modules to control their behavior. In this case, we are using the `count` meta-argument to create multiple S3 buckets based on the values in the `bucket_names` variable.
resource "aws_s3_bucket" "first_bucket" {
  count  = length(var.bucket_names)
  bucket = var.bucket_names[count.index]

  tags = merge(local.common_tags, {
    Name        = var.bucket_names[count.index]
    Environment = var.environment
  })
}

# meta-arguments are special arguments that can be used with resources and modules to control their behavior. In this case, we are using the `for_each` meta-argument to create multiple S3 buckets based on the values in the `bucket_name_set` variable.
resource "aws_s3_bucket" "second_bucket" {
  for_each = var.bucket_name_set
  bucket   = each.value

  tags = merge(local.common_tags, {
    Name        = each.value
    Environment = var.environment
  })

  depends_on = [ aws_s3_bucket.first_bucket ]
}
