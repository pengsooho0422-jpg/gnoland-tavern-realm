package tavern

import (
	"std"
	"strconv"

	"gno.land/p/demo/avl"
	"gno.land/p/demo/ufmt"
)

type Quest struct {
	ID          int
	Author      std.Address
	Title       string
	RewardGNOT  int64
	CompletedBy string
}

var (
	quests   *avl.Tree
	nextID   int
	reputation *avl.Tree
)

func init() {
	quests = avl.NewTree()
	reputation = avl.NewTree()
	nextID = 1
}

func PostQuest(title string, reward int64) int {
	if title == "" {
		panic("title required")
	}
	caller := std.PreviousRealm().Address()
	id := nextID
	nextID++
	q := &Quest{
		ID:         id,
		Author:     caller,
		Title:      title,
		RewardGNOT: reward,
	}
	quests.Set(strconv.Itoa(id), q)
	return id
}

func CompleteQuest(id int) {
	key := strconv.Itoa(id)
	val, ok := quests.Get(key)
	if !ok {
		panic("quest not found")
	}
	q := val.(*Quest)
	if q.CompletedBy != "" {
		panic("already completed")
	}
	caller := std.PreviousRealm().Address().String()
	q.CompletedBy = caller
	repVal, exists := reputation.Get(caller)
	rep := 0
	if exists {
		rep = repVal.(int)
	}
	reputation.Set(caller, rep+10)
}

func Render(path string) string {
	out := "# Gnome Tavern On-Chain Quest Board\n\n"
	out += ufmt.Sprintf("Total Quests: %d\n\n", quests.Size())
	quests.Iterate("", "", func(key string, value interface{}) bool {
		q := value.(*Quest)
		status := "OPEN"
		if q.CompletedBy != "" {
			status = "DONE by " + q.CompletedBy
		}
		out += ufmt.Sprintf("- #%d **%s** (%d GNOT) [%s]\n", q.ID, q.Title, q.RewardGNOT, status)
		return false
	})
	return out
}
