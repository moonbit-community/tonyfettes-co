///|
async fn[T] with_tmpdir(prefix~ : String, f : async (@path.Path) -> T) -> T {
  let tmpdir = @fs.tmpdir(prefix~)
  let value = {
    errdefer @async.protect_from_cancel(() => {
      @async.with_timeout_opt(1000, () => @fs.remove(tmpdir, recursive=true))
      |> ignore()
    })
    f(@path.Path(tmpdir))
  }
  @fs.remove(tmpdir, recursive=true)
  value
}
