resource "github_team_repository" "this" {
  for_each = local.team_access

  team_id    = each.value.team
  repository = github_repository.this[each.value.repo].name
  permission = each.value.permission
}
