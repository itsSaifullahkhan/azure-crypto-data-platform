resource "databricks_sql_endpoint" "this" {
  name             = "sqlw-${var.project_name}-${var.environment}"
  cluster_size     = "2X-Small"
  auto_stop_mins   = 10
  min_num_clusters = 1
  max_num_clusters = 1

  tags {
    custom_tags {
      key   = "project"
      value = var.project_name
    }
  }
}
