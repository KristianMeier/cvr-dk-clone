import { useNavigate } from 'react-router-dom'
import { SmallContainer } from '../../Components/Other/SmallContainer'
import { LANDING_PAGE_PATH } from '../../Constants/Constants'
import { Loading } from '../../Components/Loading'
import { useFetchTwo } from '../../Hooks/useFetchTwo'
import { Error } from '../../Components/Error'

export const UserHint = () => {
  const navigate = useNavigate()
  const { apiData, loading, error } = useFetchTwo()

  if (loading) return <Loading />
  if (error) return <Error />

  const allCompanies = apiData.searchData.companies

  const companyNames = allCompanies.map(({ companyName, index }) => (
    <p key={companyName + index}>{companyName}</p>
  ))

  return (
    <SmallContainer
      title="Beneath are the companies in the database"
      onClick={() => navigate(LANDING_PAGE_PATH)}
      btnText="To Frontpage"
      content={companyNames}
    />
  )
}
