import { SmallContainer } from '../../Components/Other/SmallContainer'
import { DataFromLambda } from './DataFromLambda'
import { TERRAFORM_LOGO_URL } from '../../Constants/Constants'

export const About = () => (
  <SmallContainer
    content={
      <div className="about-page">
        <>
          <h3>Image served by CloudFront</h3>
          <img
            src={TERRAFORM_LOGO_URL}
            alt="Terraform Logo"
          />
        </>
        <DataFromLambda />
      </div>
    }
  />
)
