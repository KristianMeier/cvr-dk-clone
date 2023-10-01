import { VirkopediaArticle } from './VirkopediaArticle'
import { VirkopediaTab } from './VirkopediaTab'
import { useState } from 'react'
import { Loading } from '../../Components/Loading'
import { useFetchTwo } from '../../Hooks/useFetchTwo'
import { Error } from '../../Components/Error'

export const Virkopedia = () => {
  const { apiData, loading, error } = useFetchTwo()

  const [activeButtonIndex, setActiveButtonIndex] = useState(0)

  if (loading) return <Loading />
  if (error) return <Error />

  const allArticles = apiData.virkopediaData

  const { paragraphs, heading } = allArticles[activeButtonIndex]

  return (
    <div className="virkopedia">
      <h2>Virkopedia</h2>
      <div className="virkopedia-container">
        <div className="btn-container">
          {allArticles.map(({ heading }, index) => (
            <VirkopediaTab
              key={heading + index}
              setActiveButtonIndex={setActiveButtonIndex}
              heading={heading}
              index={index}
              activeButtonIndex={activeButtonIndex}
            />
          ))}
        </div>
        <VirkopediaArticle
          heading={heading}
          paragraphs={paragraphs}
        />
      </div>
    </div>
  )
}
