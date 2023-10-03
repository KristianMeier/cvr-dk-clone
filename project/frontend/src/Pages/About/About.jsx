import { useNavigate } from 'react-router'
import { SmallContainer } from '../../Components/Other/SmallContainer'
import { routing } from '../../Constants/routing'
import { DataFromLambda } from './DataFromLambda'

export const About = () => {
  const navigate = useNavigate()

  return (
    <SmallContainer
      title={'About The Project'}
      content={
        <div>
          <img
            src="https://di8gmwvxboupb.cloudfront.net/static/terraform.png"
            alt="Terraform"
          />
          <DataFromLambda />
        </div>
      }
      onClick={() => navigate(routing.landingpage.path)}
      btnText="To Frontpage"
    />
  )
}
