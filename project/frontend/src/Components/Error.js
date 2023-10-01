import { useFetch } from '../Hooks/useFetch'

export const Error = () => {
  const { error } = useFetch()

  return <h2>{error?.message}</h2>
}
