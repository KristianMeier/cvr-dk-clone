import { useFetchTwo } from '../Hooks/useFetchTwo'

export const Error = () => {
  const { error } = useFetchTwo()

  return <h2>{error?.message}</h2>
}
