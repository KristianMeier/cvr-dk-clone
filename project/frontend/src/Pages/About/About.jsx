import { useNavigate } from 'react-router'
import { SmallContainer } from '../../Components/Other/SmallContainer'
import { routing } from '../../Constants/routing'

export const About = () => {
  const navigate = useNavigate()

  return (
    <SmallContainer
      title={'About The Project'}
      content={
        <img
          src="https://di8gmwvxboupb.cloudfront.net/static/terraform.png"
          alt="Terraform"
        />
      }
      onClick={() => navigate(routing.landingpage.path)}
      btnText="To Frontpage"
    />
  )
}
