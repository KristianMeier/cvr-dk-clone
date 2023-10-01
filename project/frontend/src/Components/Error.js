import { useFetchTwo } from '../Hooks/useFetchTwo'

export const Error = () => {
  const { error } = useFetchTwo()

  return (
    <>
      <h1>Error!</h1>
      <p>{error.message}</p>
    </>
  )
}
