import { useFetch } from '../../Hooks/useFetch'
import { LAMBDA_ENDPOINT_DATA } from '../../Constants/Constants'

export const DataFromLambda = () => {
  const { apiData, loading, error } = useFetch(LAMBDA_ENDPOINT_DATA)

  if (loading) return <p>Loading</p>
  if (error) return <p>No access data from Lambda.</p>

  return (
    <div className="data-from-lambda">
      <h3>Data from Lambda</h3>
      <p>{apiData.data.title}</p>
    </div>
  )
}
