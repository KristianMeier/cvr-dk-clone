import { useNavigate } from 'react-router'
import { SmallContainer } from '../../Components/Other/SmallContainer'
import { routing } from '../../Constants/routing'
import { DataFromLambda } from './DataFromLambda'
import { LOGO_PATH_EXTERNAL } from '../../Constants/Constants'

export const About = () => {
  const navigate = useNavigate()

  return (
    <SmallContainer
      title={'About The Project'}
      content={
        <div>
          <img
            src={LOGO_PATH_EXTERNAL}
            alt="Terraform Logo"
          />
          <DataFromLambda />
        </div>
      }
      onClick={() => navigate(routing.landingpage.path)}
      btnText="To Frontpage"
    />
  )
}
