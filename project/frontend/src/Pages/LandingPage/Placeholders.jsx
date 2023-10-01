import { Placeholder } from '../../Components/Placeholder/Placeholder'
import { PlaceholderWrapper } from '../../Components/Placeholder/PlaceholderWrapper'
import { Loading } from '../../Components/Loading'
import { useFetchTwo } from '../../Hooks/useFetchTwo'
import { Error } from '../../Components/Error'

export const Placeholders = () => {
  const { apiData, loading, error } = useFetchTwo()

  if (loading) return <Loading />
  if (error) return <Error />

  const placeholderWrapperData = [
    apiData.placeholderData.rowOne,
    apiData.placeholderData.rowTwo,
    apiData.placeholderData.rowThree,
  ]

  return (
    <>
      {placeholderWrapperData.map((placeholders) => (
        <PlaceholderWrapper key={placeholders}>
          {placeholders.map(({ className, title }) => (
            <Placeholder
              key={title}
              className={className}
              title={title}
            />
          ))}
        </PlaceholderWrapper>
      ))}
    </>
  )
}
