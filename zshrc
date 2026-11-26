# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
EXPORT_THIS_ZSH_DIR="$HOME/.oh-my-zsh"
if [[ -d $EXPORT_THIS_ZSH_DIR ]]; then
	export ZSH=$EXPORT_THIS_ZSH_DIR
else
	echo "Error: $EXPORT_THIS_ZSH_DIR cannot be found."
fi

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
#ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
	git
	alias-tips
	colored-man-pages
	colorize
	zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# User configuration

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

export EDITOR='vim'

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
ZSH_THEME="agnoster"

source $HOME/.oh-my-zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export ZSH=$HOME/.oh-my-zsh
source $ZSH/oh-my-zsh.sh

if command -v setopt 2>/dev/null >/dev/null; then
	setopt inc_append_history
	setopt share_history
	setopt correct_all
	setopt MENU_COMPLETE
	setopt AUTO_LIST
	setopt CDABLE_VARS
	setopt AUTO_PUSHD
	setopt AUTO_CD
	setopt CHASE_DOTS
else
	echo "setopt cannot be found"
fi

if command -v zle 2>/dev/null >/dev/null; then
	if command -v bindkey 2>/dev/null >/dev/null; then
		rationalise-dot() {
			if [[ $LBUFFER = *.. ]]; then
				LBUFFER+=/..
			else
				LBUFFER+=.
			fi
		}

		zle -N rationalise-dot
		bindkey . rationalise-dot
	fi
else
	echo "zle cannot be found"
fi

if command -v git 2>/dev/null >/dev/null; then
	alias gitc="git clone --depth=1 ."
	alias lgl="git log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --"
fi

if command -v exa > /dev/null; then
	alias ll='exa -l'
	alias lll='exa -l | less'
	alias lla='exa -la'
	alias llt='exa -T'
	alias llfu='exa -bghHliS --git'
fi

alias cp='cp -R'
alias scp='scp -r'
alias mkdir='mkdir -p'

if command -v vim 2>/dev/null >/dev/null; then
	alias vim="vim -p"
fi

if command -v bindkey 2>/dev/null >/dev/null; then
	# Enable alt arrow keys for movements
	bindkey "^[[1;3C" forward-word
	bindkey "^[[1;3D" backward-word

	# Delete next word with alt del
	bindkey '^[[3;3~' kill-word
fi

#powerlevel10k
if [[ -f "~/.powerlevel10k/powerlevel10k.zsh-theme" ]]; then
	source ~/.powerlevel10k/powerlevel10k.zsh-theme
	ZSH_THEME=".powerlevel10k/powerlevel10k"
	# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
	[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
fi

export http_proxy=
export https_proxy=

rtest () {
        RANDOMNUMBER=$(shuf -i 1-100000 -n 1)
        while [[ -e "$HOME/test/randomtest_$RANDOMNUMBER" ]]
        do
                RANDOMNUMBER=$(shuf -i 1-100000 -n 1)
        done
        mkdir -p -p "$HOME/test/randomtest_$RANDOMNUMBER"
        cd "$HOME/test/randomtest_$RANDOMNUMBER"
}

mkdir -p $HOME/.local/bin/
PATH=$HOME/.local/bin/:$PATH
export PATH

if which curl 2>/dev/null >/dev/null; then
	if ! command -v yt-dlp 2>/dev/null >/dev/null; then
		mkdir -p $HOME/.local/bin/
		curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o ~/.local/bin/yt-dlp
		chmod a+rx $HOME/.local/bin/yt-dlp
		export PATH
	fi
else
	echo "curl is not installed. Cannot auto-download yt-dlp"
fi

if command -v yt-dlp >/dev/null; then
	ytmp3 () {
		yt -x --audio-format mp3 --audio-quality 0 $*
	}

	if command -v ffmpeg 2>/dev/null >/dev/null; then
		if command -v whiptail 2>/dev/null >/dev/null; then
			if command -v wget 2>/dev/null >/dev/null; then
				cut_domian() {
					set -x
					id=$1
					from=$2
					to=$3

					outputfilename=$(whiptail --inputbox "Name of the file?" 8 39 "Domian, " --title "cut_domian" 3>&1 1>&2 2>&3)
					if [[ $? != 0 ]]; then
						return;
					fi
					# Domian, Daniel (18) ist Daniel.
					outputfilename=$(echo $outputfilename | sed -e 's/\.+$//' | sed -e 's/ (/, /g' | sed -e 's/) /, /')
					outputfilename="$outputfilename.mp4"

					TMPFILEYTDL=".$RANDOM.mp3"
					yt -i -x --audio-format mp3 --audio-quality 0  $1 --output=$TMPFILEYTDL

					if [[ ! -e domian.jpg ]]; then
						wget optimalbliss.de/domian.jpg
					fi

					set -x

					TMPFILEFFMPEG=.$RANDOM.mp3
					ffmpeg -i $TMPFILEYTDL -ss "$from" -to "$to" $TMPFILEFFMPEG

					ffmpeg -loop 1 -i domian.jpg -i $TMPFILEFFMPEG -c:a copy -c:v libx264 -shortest $outputfilename

					rm $TMPFILEFFMPEG $TMPFILEYTDL
					echo $outputfilename
				}

				audiodomian () {
					set -x
					inputfile=$1

					# Domian_2006-10-03.lq.ogg 
					outputfilename="$(echo $inputfile | sed -e 's/.*\///' | sed -e 's/-/./g' | sed -e 's/_/ - /g' | sed -e 's/\.[hl]q\.ogg//' | sed -E 's/([0-9]{4})\.([0-9]{1,2})\.([0-9]{1,2})/\3.\2.\1/').mp4"

					if [[ -z $inputfile ]]; then
						echo "First parameter cannot be empty, must be existing audio file"
						return
					fi

					if [[ ! -e $inputfile ]]; then
						echo "First parameter cannot be empty, must be existing audio file"
						return
					fi

					if [[ ! -e domian.jpg ]]; then
						wget optimalbliss.de/domian.jpg
					fi

					ffmpeg -loop 1 -i domian.jpg -i $inputfile -c:a copy -c:v libx264 -shortest $outputfilename

					set +x
					notify-send "$outputfilename"
				}

				audiodomiandir () {
					for i in $(ls *.hq.ogg); do
						audiodomian $i
					done
					for i in $(ls *.lq.ogg); do
						audiodomian $i
					done
				}
			fi
		fi
	fi

	yt () {
		yt-dlp $*
	}

	function download_transcription {
		ID=$1
		LANG=$2

		if [[ -z $LANG ]]; then
			INSTALL=en
		fi

		yt-dlp --write-sub --sub-lang $LANG --skip-download $ID
	}

	function youtube_playlist_previewer {
		PLAYLIST=$1

		TMPFILE=$RANDOM.txt

		yt-dlp -j --flat-playlist $PLAYLIST | jq -r '.id' > $TMPFILE

		FILENAME=index.html

		echo "<head>" > $FILENAME
		echo "<style>#images{ text-align:center; margin:50px auto; }" >> $FILENAME
		echo "#images a{margin:0px 20px; display:inline-block; text-decoration:none; color:black; }" >> $FILENAME
		echo ".caption { width: 150px; height: 80px; overflow-y: auto; }" >> $FILENAME
		echo "</style>" >> $FILENAME
		echo '<meta charset="UTF-8">' >> $FILENAME
		echo "</head>" >> $FILENAME
		echo '<div id="images">' >> $FILENAME

		cat $TMPFILE  | perl -lne 'while (<>) { 
		chomp; 
		$id = $_; 
		$title = q##;
		if(!-e qq#.$id# || -z qq#.$id#) {
			system(qq#yt-dlp --get-filename -o "%(title)s" -- $id > .$id#);
		}
		$title = qx(cat .$id);
		print qq#<a href="https://youtube.com/watch?v=$id"><img src="https://i.ytimg.com/vi/$id/hqdefault.jpg" width="150px"><div class="caption">$title</div></a>\n#;
	}' >> $FILENAME

	echo "</div>" >> $FILENAME

	rm $TMPFILE
}


fi

if command -v gs >/dev/null; then
	function make_pdf_smaller {
		if [[ -e $1 ]]; then
			RANDPDF="$RANDOM$RANDOM$RANDOM.pdf"
			gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/screen -dNOPAUSE -dQUIET -dBATCH -sOutputFile="$RANDPDF" "$1"
			mv "$1" "$1.old"
			mv "$RANDPDF" "$1"
		fi
	}
fi

function treesize {
	du -k --max-depth=1 | sort -nr | awk '
		BEGIN {
			split("KB,MB,GB,TB", Units, ",");
		}
		{
			u = 1;
			while ($1 >= 1024) {
				$1 = $1 / 1024;
				u += 1
			}
		$1 = sprintf("%.1f %s", $1, Units[u]);
		print $0;
		}
	'
}

function mytail {
	tail -n1000000 -f *$1*
}

if command -v scontrol >/dev/null; then
	function slurmlogpath { scontrol show job $1 | grep StdOut | sed -e 's/^\s*StdOut=//' }
	function stail { tail -f -n100000 `slurmlogpath $1` }
	function staill { tail -f -n100 `slurmlogpath $1` }
	function stailn { tail -f -n $1 `slurmlogpath $2` }
fi

if command -v whypending >/dev/null; then
	function showmyjobsstatus { 
	    if [ $# -eq 0 ]; then
		for i in $(squeue -u $USER | grep -v JOBID | sed -e 's/^\s*//' | sed -e 's/\s.*//'); do 
		    echo ">>>>>> $i"; whypending $i | egrep "(Position in)|(Estimated)";
		done 
	    else 
		echo ">>>>>> $i"; whypending $1 | egrep "(Position in)|(Estimated)";
	    fi
	}
fi

if command -v squeue >/dev/null; then
	function ftails {
		if [ $# -eq 0 ]; then
			SLURMID=$(squeue -u $USER | cut -d' ' -f11- | sed -e 's/\s.*//' | egrep -v "^\s*$" | sort -nr | head -n1)
			if [ ! -z $SLURMID ]; then
				tail -f $(slurmlogpath $SLURMID)
			fi
		else
			tail -f $(slurmlogpath $1)
		fi
	}
fi

function countdown() {
	secs=$1
	shift
	msg=$@
	while [ $secs -gt 0 ]
	do
		printf "\r\033[KWaiting %.d seconds $msg" $((secs--))
		sleep 1
	done
	echo
}

function myavg () {
	OUTPUT="count,ave,median,first,last\n"
	OUTPUT2=$(awk '
		BEGIN {
			c = 0;
			sum = 0;
		}
		$1 ~ /^(\-)?[0-9]*(\.[0-9]*)?$/ {
			a[c++] = $1;
			sum += $1;
		}
		END {
			ave = sum / c;
			if( (c % 2) == 1 ) {
				median = a[ int(c/2) ];
			} else {
				median = ( a[c/2] + a[c/2-1] ) / 2;
			}
			OFS=",";
			print c, ave, median, a[0], a[c-1];
		}
	')
	echo "$OUTPUT$OUTPUT2" | sed -e 's/^/| /' -e 's/,/,| /g' -e 's/$/,|/' | column -t -s,
}

if command -v mongo >/dev/null; then
	function mongodbtojson {
	    ip=$1
	    port=$2
	    dbname=$3
	    mongo --quiet mongodb://$ip:$port/$dbname --eval "db.jobs.find().pretty().toArray();"
	}
fi

function mount_iso {
	TO=/media/iso
	sudo umount $TO
	sudo mkdir -p $TO
	sudo mount $1 $TO -o loop
	echo "Mounted to $TO"
}

if command -v whiptail 2>/dev/null >/dev/null; then
	function create_digraph {
		filename=""
		while [[ -z $filename ]]; do
			filename=$(whiptail --inputbox "Filename without .dot" 8 39 "" --title "Create Digraph Dialog" 3>&1 1>&2 2>&3)	
			exitstatus=$?
			if [ $exitstatus != 0 ]; then
				return
			fi

			if [[ -e "$filename.dot" ]]; then
				whiptail --title "Warning" --msgbox "There are already files called either $filename.dot or $filename.svg. Enter another name please." 8 78
				filename=""
			fi
		done
		exitstatus=$?
		if [ $exitstatus = 0 ]; then
			filename_with_dot=${filename}.dot
			echo "digraph a {" >> $filename_with_dot
			echo "}" >> $filename_with_dot
			echo "dot -Tsvg $filename.dot > $filename.svg"
			vi $filename.dot
			echo "dot -Tsvg $filename.dot > $filename.svg && firefox $filename.svg" | xclip -selection c
			echo "dot -Tsvg $filename.dot > $filename.svg && firefox $filename.svg"
			echo "(This command has been copied to your clipboard. Press CTRL-Shift-V to insert it now.)"
		else
			echo "User selected Cancel."
		fi
	}

	function create_graph {
		filename=""
		while [[ -z $filename ]]; do
			filename=$(whiptail --inputbox "Filename without .dot" 8 39 "" --title "Create Graph Dialog" 3>&1 1>&2 2>&3)	
			exitstatus=$?
			if [ $exitstatus != 0 ]; then
				return
			fi

			if [[ -e "$filename.dot" ]]; then
				whiptail --title "Warning" --msgbox "There are already files called either $filename.dot or $filename.svg. Enter another name please." 8 78
				filename=""
			fi
		done
		exitstatus=$?
		if [ $exitstatus = 0 ]; then
			filename_with_dot=${filename}.dot
			echo "graph a {" >> $filename_with_dot
			echo "}" >> $filename_with_dot
			vi $filename.dot
			echo "dot -Tsvg $filename.dot > $filename.svg && firefox $filename.svg" | xclip -selection c
			echo "dot -Tsvg $filename.dot > $filename.svg && firefox $filename.svg"
			echo "(This command has been copied to your clipboard. Press CTRL-Shift-V to insert it now.)"
		else
			echo "User selected Cancel."
		fi
	}

	function rcreate_graph {
		rtest
		create_graph
	}

	function rcreate_digraph {
		rtest
		create_digraph
	}

	function latextemplate {
		filename=""
		while [[ -z $filename ]]; do
			filename=$(whiptail --inputbox "Filename without .tex" 8 39 "" --title "Dialog" 3>&1 1>&2 2>&3)	
			exitstatus=$?
			if [ $exitstatus != 0 ]; then
				return
			fi

			if [[ -e "$filename.tex" ]]; then
				whiptail --title "Warning" --msgbox "There are already files called either $filename.tex. Enter another name please." 8 78
				filename=""
			fi
		done

		DOCUMENTCLASS=$(whiptail --title "LaTeX-Documentclass for this document" --radiolist \
			"Choose a document class" 20 78 10 \
			"scrartcl" "KOMA-class for articles" ON \
			"scrbook" "KOMA-class for books" OFF \
			"scrreprt" "KOMA-class for reports" OFF \
			"scrlttr2" "KOMA-class for letters" OFF \
			"standalone" "Standalone image (e.g. for TikZ)" OFF \
			"beamer" "For presentations" OFF 3>&1 1>&2 2>&3)
		exitstatus=$?
		if [ $exitstatus != 0 ]; then
			return
		fi

		AUTHORNAME=$(cat ~/.defaultnamebrief 2>/dev/null)
		AUTHORNAME=$(whiptail --inputbox "Author name?" 8 49 "$AUTHORNAME" --title "Name of the Author of this document" 3>&1 1>&2 2>&3)
		exitstatus=$?
		if [ $exitstatus != 0 ]; then
			return
		fi

		TITLE=$(whiptail --inputbox "Title of the paper?" 8 39 "" --title "Title of this paper" 3>&1 1>&2 2>&3)

		exitstatus=$?
		if [ $exitstatus = 0 ]; then
			filename_with_tex=${filename}.tex

			echo "\\\\documentclass{${DOCUMENTCLASS}}" >> $filename_with_tex
			echo "" >> $filename_with_tex
			echo "% These are only some keywords for the autocompletion-feature of many editors: section, subsection, subsubsection, paragraph," >> $filename_with_tex
			echo "% includegraphics, width, linewidth, linespread, figure, wrapfigure, caption, label, footnote, equation, input, cite, citetitle," >> $filename_with_tex
			echo "% citeauthor, footfullcite, tableofcontents, printbibliography, clearpage, frq, frqq, flq, flqq, grq, grqq, glq, glqq, textit," >> $filename_with_tex
			echo "% texttt, mathrm, dots, pmatrix, centering, phantom, minipage, ensuremath, hfill, vfill, " >> $filename_with_tex
			echo "" >> $filename_with_tex
			if [[ "$DOCUMENTCLASS" = "beamer" ]]; then
				echo "\\\\usetheme{Dresden}" >> $filename_with_tex
				echo "\\\\usecolortheme{dolphin}" >>  $filename_with_tex
				echo "\\\\setbeamertemplate{caption}[numbered]" >> $filename_with_tex
				echo "" >> $filename_with_tex
			fi

			if [[ $AUTHORNAME ]]; then
				if [[ $DOCUMENTCLASS != "beamer" ]]; then
					echo "\\\\usepackage[" >> $filename_with_tex
					echo "	hidelinks," >> $filename_with_tex
					echo "	breaklinks=true," >> $filename_with_tex
					echo "	pdftex," >> $filename_with_tex
					echo "	pdfauthor={$AUTHORNAME}," >> $filename_with_tex
					if [[ ! -z $TITLE ]]; then
						echo "	pdftitle={$TITLE}," >> $filename_with_tex
					fi
					echo "	pdfsubject={}," >> $filename_with_tex
					echo "	pdfkeywords={}," >> $filename_with_tex
					echo "	pdfproducer={}," >> $filename_with_tex
					echo "	pdfcreator={}]{hyperref}" >> $filename_with_tex
				fi
			fi

			if [[ ! "$DOCUMENTCLASS" = "beamer" ]]; then
				echo "\\\\newcommand{\\\\centeredquote}[2]{" >> $filename_with_tex
				echo "	\\\\hbadness=5000" >> $filename_with_tex
				echo "	\\\\vspace{-1em}" >> $filename_with_tex
				echo "	\\\\begin{flushright}" >> $filename_with_tex
				echo "		\\\\item\\\\frqq\\\\textsl{#1}\\\\flqq\ " >> $filename_with_tex
				echo "	\\\\end{flushright}" >> $filename_with_tex
				echo "	\\\\nopagebreak" >> $filename_with_tex
				echo "	\\\\hfill ---\\\\,\\\\textsc{#2}\\\\newline" >> $filename_with_tex
				echo "	\\\\vspace{-1em}" >> $filename_with_tex
				echo "}" >> $filename_with_tex
				echo "" >> $filename_with_tex
				echo "\\\\newcommand{\\\\centeredquoteunknownsource}[1]{" >> $filename_with_tex
				echo "	\\\\hbadness=5000" >> $filename_with_tex
				echo "	\\\\vspace{-1em}" >> $filename_with_tex
				echo "	\\\\begin{quotation}" >> $filename_with_tex
				echo "		\\\\begin{flushright}" >> $filename_with_tex
				echo "			\\\\item\\\\frqq\\\\textsl{#1}\\\\flqq\\\\ " >> $filename_with_tex
				echo "		\\\\end{flushright}" >> $filename_with_tex
				echo "	\\\\end{quotation}" >> $filename_with_tex
				echo "	\\\\vspace{-1em}" >> $filename_with_tex
				echo "}" >> $filename_with_tex
			fi

			echo "\\\\usepackage[utf8]{inputenc}" >> $filename_with_tex
			echo "\\\\usepackage[T1]{fontenc}" >> $filename_with_tex
			echo "\\\\usepackage[sc,osf]{mathpazo}" >> $filename_with_tex
			echo "\\\\usepackage{fourier}" >> $filename_with_tex
			echo "\\\\usepackage{soulutf8}" >> $filename_with_tex
			echo "\\\\usepackage{graphicx}" >> $filename_with_tex
			echo "\\\\usepackage{amsmath}" >> $filename_with_tex
			echo "\\\\usepackage{amssymb}" >> $filename_with_tex
			echo "\\\\usepackage[ngerman]{babel}" >> $filename_with_tex
			echo "" >> $filename_with_tex
			echo "\\\\emergencystretch2em" >> $filename_with_tex
			echo "" >> $filename_with_tex
			if [[ -e "literatur.bib" || -e "../literatur.bib" ]]; then
				echo "\\\\usepackage[" >> $filename_with_tex
				echo "	citestyle=authortitle-ibid," >> $filename_with_tex
				echo "	isbn=true," >> $filename_with_tex
				echo "	url=true,">> $filename_with_tex
				echo "	backref=true," >> $filename_with_tex
				echo "	backrefstyle=none," >> $filename_with_tex
				echo "	pagetracker=true," >> $filename_with_tex
				echo "	maxbibnames=50," >> $filename_with_tex
				echo "	defernumbers=true," >> $filename_with_tex
				echo "	maxcitenames=10," >> $filename_with_tex
				echo "	backend=bibtex," >> $filename_with_tex
				echo "	urldate=comp," >> $filename_with_tex
				echo "	dateabbrev=false," >> $filename_with_tex
				echo "	sorting=nty" >> $filename_with_tex
				echo "]{biblatex}" >> $filename_with_tex
				if [[ -e "literatur.bib" ]]; then
					echo "\\\\bibliography{literatur.bib}" >> $filename_with_tex
				else
					echo "\\\\bibliography{../literatur.bib}" >> $filename_with_tex
				fi
			fi

			echo "" >> $filename_with_tex
			echo "\\\\begin{document}" >> $filename_with_tex
			if [[ ! -z $AUTHORNAME ]]; then
				echo "\\\\author{$AUTHORNAME}" >> $filename_with_tex
			fi
			if [[ ! -z $TITLE ]]; then
				echo "\\\\title{$TITLE}" >> $filename_with_tex
			fi
			echo "" >> $filename_with_tex
			if [[ "$DOCUMENTCLASS" = "beamer" ]]; then
				echo "\\\\frame{" >> $filename_with_tex
				echo "	\\\\begin{itemize}[<+->]" >> $filename_with_tex
				echo "		\\\\item Items will be shown step" >> $filename_with_tex
				echo "		\\\\item by step" >> $filename_with_tex
				echo "		\\\\item step" >> $filename_with_tex
				echo "	\\\\end{itemize}" >> $filename_with_tex
				echo "}" >> $filename_with_tex
				echo "" >> $filename_with_tex

				echo "\\\\frame{" >> $filename_with_tex
				echo "	\\\\begin{itemize}" >> $filename_with_tex
				echo "		\\\\item Items will be shown all" >> $filename_with_tex
				echo "		\\\\item at" >> $filename_with_tex
				echo "		\\\\item once" >> $filename_with_tex
				echo "	\\\\end{itemize}" >> $filename_with_tex
				echo "}" >> $filename_with_tex
				echo "" >> $filename_with_tex
			fi
			echo "" >> $filename_with_tex # In the second last fully empty line the cursor will jump to automagically with $LINE_TO_JUMP_TO
			echo "" >> $filename_with_tex # and this line.
			echo "\\\\end{document}" >> $filename_with_tex

			LINE_TO_JUMP_TO=$(grep -nP '^$' $filename_with_tex | tail -n2 | head -n1 | sed -e 's/://')

			if [[ "$EDITOR" == "vim" ]]; then
				$EDITOR +${LINE_TO_JUMP_TO} $filename_with_tex
			elif [[ "$EDITOR" == "kate" ]]; then
				$EDITOR -l ${LINE_TO_JUMP_TO} $filename_with_tex
			else
				$EDITOR $filename_with_tex
			fi

			COMMAND="latexmk -pdf -halt-on-error $filename.tex && evince $filename.pdf"
			echo "$COMMAND" | xclip -selection c
			echo "$COMMAND"
			echo "(This command has been copied to your clipboard. Press CTRL-Shift-V to insert it now.)"
		else
			echo "User selected Cancel."
		fi
	}

	alias lt="latextemplate"
else
	echo "whiptail cannot be found"
fi

function clean_latex_tmp_files {
	rm *.aux
	rm *.nav
	rm *.out
	rm *.snm
	rm *.toc
	rm *.fdb_latexmk
	rm *.fls
	rm *.log
}

export _JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=on'

function "$" () { $@ }

function mc () {
	mkdir $1
	cd $1
}

function forceumountcifs () {
	sudo umount -a -t cifs -l
}

if command -v javac 2>/dev/null >/dev/null; then
	function jc {
		(for i in *.java; do 
			md5sum_filename=".$(echo $i | md5sum | sed -e 's/\s*-//')"
			md5sum_content="$(cat $i | md5sum | sed -e 's/\s*-//')"
			RECOMPILE=0
			if [[ -e $md5sum_filename ]]; then
				if [[ $(cat $md5sum_filename) =~ "$md5sum_content" ]]; then
					RECOMPILE=0
				else
					RECOMPILE=1
				fi
			else
				RECOMPILE=1
			fi

			echo "$i:"
			if [[ "$RECOMPILE" == "1" ]]; then
				javac $i
				echo $md5sum_content > $md5sum_filename
			else
				echo "No need for recompiling";
				echo $md5sum_content > $md5sum_filename
			fi

		done)
	}
fi

if command -v apt-cache 2>/dev/null >/dev/null; then
	acs () {
		apt-cache search $1
	}
fi

if command -v arp-scan 2>/dev/null >/dev/null || [[ -e /usr/sbin/arp-scan ]] ; then
	if command -v dialog 2>/dev/null >/dev/null; then
		function arp {
			let i=0 # define counting variable
			W=() # define working array
			while read -r line; do # process file by file
				let i=$i+1
				W+=($i "$line")
			done < <(ls -1 /sys/class/net)
			FILE=$(dialog --title "Available network devices for ARP-scan" --menu "Chose one" 24 80 17 "${W[@]}" "q" "quit" 3>&2 2>&1 1>&3)
			clear
			if [ $? -eq 0 ]; then
				if [[ "$FILE" =~ "quit" ]]; then
					return 0
				fi
				RESULT=$(ls -1 /sys/class/net | head -n $(($FILE)) | tail -n1)
			else
				return $?
			fi

			if [[ ! -z $RESULT ]]; then
				if [[ -e /sys/class/net/$RESULT ]]; then
					sudo arp-scan --interface=$RESULT --localnet

					echo "Press any key to continue"
					while [ true ] ; do
						read -t 3 -n 1
						if [ $? = 0 ] ; then
							arp
						else
							return
						fi
					done
				else
					return 0
				fi
			else
				return 0
			fi
		}
	fi
fi

if command -v scanimage 2>/dev/null >/dev/null; then
	function scan_here () {
		max_number=$(ls | grep out | grep jpg | sed -e 's/out//' | sed -e 's/\.jpg//' | sort -nr | head -n1)
		STARTPDF=$(echo "$max_number+1" | bc)
		echo "Starting at $STARTPDF"
		scanimage --batch --batch-start=$STARTPDF --source="ADF Duplex" --resolution 300 --format=jpeg --mode Color
	}
fi

if command -v tesseract >/dev/null 2>/dev/null; then
	function ocr_this_folder () {
		for file in *.jpg; do
			pdfname=$(echo $file | sed -e 's/\..*//');
			if [[ ! -e "$pdfname.pdf" ]]; then
				if [[ ! -e ".$pdfname.pdf_working_on" ]]; then
					touch ".$pdfname.pdf_working_on"
					tesseract -l deu $file "$pdfname" pdf;
					echo "$pdfname.pdf done"
				fi
			else
				echo "$pdfname.pdf already exists"
			fi
		done
	}
fi

if command -v pdftk >/dev/null 2>/dev/null; then
	function merge_all_out_pdfs {
		outname=gesamt.pdf
		i=1
		while [[ -e "$outname" ]]; do
			outname="gesamt_${i}.pdf"
			i=$(echo "$i+1" | bc)
		done
		pdftk *.pdf cat output gesamt.pdf
	}
fi

if command -v sudo >/dev/null 2>/dev/null; then
	if command -v apt-get >/dev/null 2>/dev/null; then
		function upgr {
			sudo apt-get update &&
			sudo apt-get -y upgrade &&
			sudo apt-get autoremove &&
			sudo apt-get upgrade -y linux-headers-amd64 linux-image-amd64 &&
			sudo apt-get autoremove
			sudo apt-get -y upgrade &&
			sudo apt-get upgrade linux-headers-amd64 linux-image-amd64
		}
	fi
fi

mcd () {
        mkdir -p -p $1
        cd $1
}

if command -v ffmpeg >/dev/null 2>/dev/null; then
	function mp4_to_gif {
		if command -v ffmpeg 2>/dev/null >/dev/null; then
			ffmpeg -i $1 -r 15 $1.gif
		else
			echo "Error: Cannot find ffmpeg. Try installing it."
		fi
	}
fi



PATH=/home/$USER/.local/bin:/home/$USER/repos/smartlocate:$PATH

keep_idle() {
	if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
		if ! command -v ydotool &> /dev/null; then
			echo "Error: Wayland detected but ydotool is missing."
			echo "Run: sudo apt update && sudo apt install ydotool"
			return 1
		fi

		while true; do
			ydotool key 107:1 107:0
			sleep 60
		done
	else
		if ! command -v xdotool &> /dev/null; then
			echo "Error: X11 detected but xdotool is missing."
			echo "Run: sudo apt update && sudo apt install xdotool"
			return 1
		fi

		while true; do
			xdotool key F15
			sleep 60
		done
	fi
}

cpwd() {
	if command -v xclip &>/dev/null; then
		pwd | xclip -selection clipboard
		echo "Current path was copied to the clipboard"
	elif command -v pbcopy &>/dev/null; then
		pwd | pbcopy
		echo "Current path was copied to the clipboard"
	else
		echo "Error: Neither xclip (Linux) nor pbcopy (macOS) are available. Install one of them."
	fi
}

if command -v squeue 2>/dev/null >/dev/null; then
	alias sq="squeue --me"

	function scancel_all {
		for i in $(squeue --me | grep -v JOBID | sed -e 's#^\s*##' -e 's#\s.*##'); do
			scancel $i
		done
	}
fi

if [[ -d $HOME/bin/ ]]; then
	PATH="$PATH:$HOME/bin/"
fi

function ft {
	tail -n1000000 -f $1
}

if command -v sbatch 2>/dev/null >/dev/null; then
	function _scancel {
		SQUEUE_OUTPUT=$(squeue -o "%i:%j" -u $USER | grep -v "JOBID:NAME")
		SCANCEL_COMMANDS=(
			'--signal=:Signal type (USR1, USR2, INT etc.)'
			'--batch:Send signal to all batch steps'
		)

		while IFS= read -r line; do
			if [[ ! -z $line ]]; then
				SCANCEL_COMMANDS+=("$line")
			fi
		done <<< "$SQUEUE_OUTPUT"
		SCANCEL_COMMANDS_STR=$(printf "\n'%s'" "${SCANCEL_COMMANDS[@]}")
		eval "_describe 'command' \"($SCANCEL_COMMANDS_STR)\""
	}

	compdef _scancel "scancel"
fi

if command -v ml 2>/dev/null >/dev/null; then
	function _ml {
		ML_COMMANDS=(
			'-t:Show computer parsable output'
			'unload:Unload a Module'
			'spider:Search for a module'
			'avail:Show available modules'
			'list:List loaded modules'
		)
		ML_COMMANDS_STR=$(printf "\n'%s'" "${ML_COMMANDS[@]}")
		eval "_describe 'command' \"($ML_COMMANDS_STR)\""
		_values -s ' ' 'flags' $(ml -t avail | sed -e 's#/$##' | tr '\n' ' ')
	}

	compdef _ml "ml"
fi

alias git='nocorrect git'

function dstop {
	docker stop $1
	docker rm $1
}

plot_yolo_results_csv () {
    local file="results.csv"
    local last_n="$1"

    if ! command -v gnuplot > /dev/null 2>&1; then
        echo "Error: gnuplot is not installed." >&2
        echo "Please install it, e.g. on Ubuntu/Debian: sudo apt-get install gnuplot" >&2
        return 1
    fi

    if [ ! -f "$file" ]; then
        echo "Error: $file not found in the current directory: $(pwd)" >&2
        echo "Please copy or move your YOLO training CSV file here and name it 'results.csv'." >&2
        return 1
    fi

    local data_source="$file"
    if [[ "$last_n" =~ ^[0-9]+$ ]]; then
        data_source=<(head -n 1 "$file"; tail -n "$last_n" "$file")
    fi

    gnuplot -persist <<EOF
set datafile separator ","
set key autotitle columnhead
set grid
set xlabel "Epoch"
set termoption noenhanced

set multiplot layout 2,2 title "YOLO Training Overview"

# Training losses
set title "Training Losses"
set ylabel "Loss"
plot "$data_source" using 1:3 with lines lw 2, "$data_source" using 1:4 with lines lw 2, "$data_source" using 1:5 with lines lw 2

# Validation losses
set title "Validation Losses"
set ylabel "Loss"
plot "$data_source" using 1:10 with lines lw 2, "$data_source" using 1:11 with lines lw 2, "$data_source" using 1:12 with lines lw 2

# Metrics (precision, recall)
set title "Precision & Recall"
set ylabel "Score"
set yrange [0:1]
plot "$data_source" using 1:6 with lines lw 2, "$data_source" using 1:7 with lines lw 2

# Metrics (mAPs)
set title "mAP Scores"
set ylabel "Score"
set yrange [0:1]
plot "$data_source" using 1:8 with lines lw 2, "$data_source" using 1:9 with lines lw 2

unset multiplot
EOF
}

function drm {
	for id in "$@"; do n=$(docker inspect --format '{{.Name}}' "$id" 2>/dev/null | sed 's:^/::'); echo "$id  ->  $n"; docker stop "$id" && docker rm "$id"; done
}

# Pfad für die Ziel-Konfiguration
BACKUP_CONFIG="$HOME/.backup_destination"

encrypt_backup() {
    local source_dir=$1

    # Ziel abfragen, falls nicht gespeichert
    if [ ! -f "$BACKUP_CONFIG" ]; then
        read -p "Wohin soll das Backup standardmäßig gespeichert werden? (Pfad): " target_base
        echo "$target_base" > "$BACKUP_CONFIG"
    fi
    local target_dir=$(cat "$BACKUP_CONFIG")

    # Prüfen ob Zielordner existiert
    if [ ! -d "$target_dir" ]; then
        read -p "Ordner $target_dir existiert nicht. Anlegen? (y/n): " confirm
        if [ "$confirm" == "y" ]; then
            mkdir -p "$target_dir"
        else
            return 1
        fi
    fi

    # Mount-Status anzeigen
    echo "--- System Info ---"
    mount | grep "on $target_dir" || echo "Hinweis: $target_dir ist kein separater Mountpoint (lokale Partition)."
    echo "-------------------"

    # Dynamischer Dateiname (Inkrementell durch Zeitstempel)
    local timestamp=$(date +%Y-%m-%d_%H-%M-%S)
    local folder_name=$(basename "$source_dir")
    local output_file="$target_dir/${folder_name}_$timestamp.tar.gz.enc"

    # Verschlüsselung starten
    echo "Verschlüssele $source_dir nach $output_file..."
    tar -czf - -C "$(dirname "$source_dir")" "$(basename "$source_dir")" | \
    openssl enc -aes-256-cbc -salt -pbkdf2 -out "$output_file"

    # How-To Datei erstellen
    cat <<EOF > "$target_dir/how_to_decrypt.txt"
ANLEITUNG ZUR ENTSCHLÜSSELUNG
Datei: $(basename "$output_file")
Befehl: openssl enc -aes-256-cbc -d -salt -pbkdf2 -in <DATEINAME> | tar -xzf - -C /ziel/pfad
Oder nutze die Funktion: decrypt_backup <DATEINAME> <ZIELORDNER>
EOF

    echo "Backup abgeschlossen: $output_file"
}

decrypt_backup() {
    local enc_file=$1
    local dest_dir=$2

    if [ -z "$enc_file" ] || [ -z "$dest_dir" ]; then
        echo "Nutzung: decrypt_backup <verschlüsselte_datei> <ziel_ordner>"
        return 1
    fi

    mkdir -p "$dest_dir"
    echo "Entschlüssele $enc_file nach $dest_dir..."
    openssl enc -aes-256-cbc -d -salt -pbkdf2 -in "$enc_file" | tar -xzf - -C "$dest_dir"
}

wayback_save() {
	local target_url="$1"
	if [[ -z "$target_url" ]]; then
		echo "Usage: wayback_save <URL>"
		return 1
	fi

	# URL-Encoding der Eingabe-URL
	local encoded_url=$(printf '%s' "$target_url" | jq -sRr @uri)

	echo "Sende $target_url an Web Archive..."

	curl 'https://web.archive.org/save/' \
		-X POST \
		-H 'Content-Type: application/x-www-form-urlencoded' \
		-H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101 Firefox/140.0' \
		--data-raw "url=${encoded_url}&capture_all=on" \
		--compressed
	}

function set_bright_screen {
	echo $(cat /sys/class/backlight/intel_backlight/max_brightness) | sudo tee /sys/class/backlight/intel_backlight/brightness
}

lmk() {
    # Entfernt .tex oder .pdf Endung, falls vorhanden, um den reinen Dateinamen zu bekommen
    local filename="${1%.*}"

    # Prüfen, ob die Datei überhaupt existiert
    if [[ ! -f "$filename.tex" ]]; then
        echo "Fehler: $filename.tex wurde nicht gefunden."
        return 1
    fi

    # Kompilieren und bei Erfolg Evince im Hintergrund starten
    latexmk -pdf -interaction=nonstopmode -f "$filename.tex" && (evince "$filename.pdf" &)
}

function o {
  local image="${OPENCODE_IMAGE:-opencode-sandbox:latest}"
  local image_version="${OPENCODE_IMAGE_VERSION:-5}"
  local base="${OPENCODE_BASE_IMAGE:-ghcr.io/anomalyco/opencode:latest}"
  local packages="${OPENCODE_PACKAGES:-git bash curl python3 py3-pip py3-virtualenv py3-setuptools py3-wheel perl perl-utils perl-app-cpanminus build-base python3-dev libffi-dev openssl-dev sqlite-dev readline-dev zlib-dev bzip2-dev xz-dev ncurses-dev chromium firefox ttf-dejavu fontconfig}"
  local cpus="${OPENCODE_CPUS:-2}"
  local memory="${OPENCODE_MEMORY:-4g}"
  local pids="${OPENCODE_PIDS:-1024}"
  local tmp_size="${OPENCODE_TMP_SIZE:-512m}"
  local shm_size="${OPENCODE_SHM_SIZE:-1g}"
  local network="${OPENCODE_NETWORK:-bridge}"
  local uid gid host_home host_config host_data host_state guest_home workdir
  uid=$(id -u) || return 1
  gid=$(id -g) || return 1
  host_home="${HOME:-}"
  if [[ -z "$host_home" ]] && command -v getent >/dev/null 2>&1; then
    host_home=$(getent passwd "$uid" 2>/dev/null | cut -d: -f6)
  fi
  host_config="${host_home}/.config/opencode"
  host_data="${host_home}/.local/share/opencode"
  host_state="${host_home}/.local/state/opencode"
  guest_home="${OPENCODE_HOME_DIR:-${host_home}/.local/share/opencode-docker/home}"
  workdir="${PWD:-$(pwd)}"

  local action=run
  case "${1:-}" in
    --help)
      cat <<'HELP'
o - opencode in einer Docker-Sandbox

Verwendung:
  o [opencode-Argumente...]   opencode im aktuellen Ordner starten
  o --continue                an opencode weiterreichen
  o session list              an opencode weiterreichen
  o -- [Argumente...]         erzwingt Weitergabe an opencode
  o --build [Argumente...]    Image bauen, falls es fehlt (ohne Args: nur bauen)
  o --rebuild [Argumente...]  Image zwingend neu bauen (ohne Args: nur bauen)
  o --shell [Argumente...]    Bash-Shell in der Sandbox oeffnen
  o --check                   Voraussetzungen pruefen und Hinweise anzeigen
  o --image                   lokalen Image-Namen anzeigen
  o --clean                   lokales Image loeschen
  o --help                    diese Hilfe

Alles ausser den oben genannten Optionen wird unveraendert an opencode
weitergegeben. Fuer die opencode-eigene Hilfe: o -- --help

Sicherheit und Limits:
  - nur der aktuelle Ordner ist als /workspace les- und schreibbar gemountet
  - ~/.config/opencode -> /home/opencode/.config/opencode (rw)
  - ~/.local/share/opencode -> /home/opencode/.local/share/opencode (rw)
  - ~/.local/state/opencode -> /home/opencode/.local/state/opencode (rw)
  - ~/.opencode ist nur die Host-Installation und wird nicht gemountet
  - /home/opencode ist ein eigenes, persistentes Home unter
    ~/.local/share/opencode-docker/home (nicht dein normales Home)
  - /tmp ist ein fluechtiges tmpfs-Dateisystem
  - Python 3, pip, venv und Perl inkl. cpan/cpanm sind vorinstalliert;
    ~/.local/bin und ~/.local/lib/perl5 sind eingebunden
  - Chromium und Firefox inkl. Fonts sind installiert; Chromium laeuft
    ohne eigenen Sandbox-Start, weil der Container die Sandbox ist
  - Root-Dateisystem ist read-only, alle Capabilities sind entfernt
  - CPU, RAM und Prozessanzahl sind begrenzt; der Container laeuft als
    deine UID/GID, damit neue Dateien dir gehoeren

Anpassbar per Umgebungsvariable:
  OPENCODE_IMAGE          lokaler Image-Name    (opencode-sandbox:latest)
  OPENCODE_BASE_IMAGE     offizielles Basisimage (ghcr.io/anomalyco/opencode:latest)
  OPENCODE_PACKAGES       apk-Pakete (git bash python3 py3-pip perl ...)
  OPENCODE_HOME_DIR       eigenes Container-Home
                          (Default: ~/.local/share/opencode-docker/home)
  OPENCODE_CPUS           2
  OPENCODE_MEMORY         4g
  OPENCODE_PIDS           1024
  OPENCODE_TMP_SIZE       512m
  OPENCODE_SHM_SIZE       1g
  OPENCODE_NETWORK        bridge
HELP
      return 0
      ;;
    --check) action=check; shift ;;
    --build) action=build; shift ;;
    --rebuild) action=rebuild; shift ;;
    --clean) action=clean; shift ;;
    --image) printf '%s\n' "$image"; return 0 ;;
    --shell) action=shell; shift ;;
    --) shift ;;
  esac

  if [[ "$action" == check ]]; then
    local failed=0
    printf 'Pruefe Voraussetzungen fuer die opencode-Docker-Sandbox:\n\n'
    if command -v docker >/dev/null 2>&1; then
      printf '  [OK]    %s\n' "$(docker --version 2>/dev/null)"
    else
      printf '  [FEHLT] docker\n'
      printf '          Debian/Ubuntu: sudo apt-get update && sudo apt-get install -y docker.io\n'
      printf '          Fedora:        sudo dnf install -y docker\n'
      printf '          Arch:          sudo pacman -S --needed docker\n'
      printf '          Oder:          https://docs.docker.com/engine/install/\n'
      failed=1
    fi
    if command -v docker >/dev/null 2>&1; then
      if docker info >/dev/null 2>&1; then
        printf '  [OK]    Docker-Daemon erreichbar\n'
      else
        printf '  [FEHLT] Docker-Daemon nicht erreichbar\n'
        printf '          Starten: sudo systemctl enable --now docker\n'
        if [[ -n "${USER:-}" ]]; then
          printf '          Rechte:  sudo usermod -aG docker "%s" && newgrp docker\n' "$USER"
        else
          printf '          Rechte:  sudo usermod -aG docker "$USER" && newgrp docker\n'
        fi
        failed=1
      fi
    fi
    local cmd
    for cmd in bash id mktemp; do
      if command -v "$cmd" >/dev/null 2>&1; then
        printf '  [OK]    %s\n' "$cmd"
      else
        printf '  [FEHLT] %s\n' "$cmd"
        failed=1
      fi
    done
    if command -v git >/dev/null 2>&1; then
      printf '  [OK]    git auf dem Host (optional, fuer Commit-Identitaet)\n'
    else
      printf '  [INFO]  git auf dem Host fehlt (nicht notwendig; im Container ist git installiert)\n'
    fi
    if command -v opencode >/dev/null 2>&1; then
      printf '  [INFO]  opencode auf dem Host vorhanden (nicht notwendig; laeuft im Container)\n'
    else
      printf '  [INFO]  opencode auf dem Host fehlt (nicht notwendig; laeuft im Container)\n'
    fi
    if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
      if docker image inspect "$image" >/dev/null 2>&1; then
        printf '  [OK]    Image %s vorhanden\n' "$image"
        local oc_version
        if oc_version=$(docker run --rm --network none --entrypoint opencode "$image" --version 2>/dev/null); then
          oc_version=${oc_version%%$'\n'*}
          printf '  [OK]    opencode im Image lauffaehig (%s)\n' "$oc_version"
        else
          printf '  [FEHLT] opencode im Image nicht lauffaehig\n'
          printf '          Image neu bauen: o --rebuild\n'
          failed=1
        fi
        local have_version
        have_version=$(docker image inspect --format '{{ index .Config.Labels "opencode.sandbox.version" }}' "$image" 2>/dev/null)
        if [[ "$have_version" == "$image_version" ]]; then
          printf '  [OK]    Image-Version %s\n' "$image_version"
        else
          printf '  [INFO]  Image veraltet (wird beim naechsten o automatisch neu gebaut)\n'
        fi
        if docker run --rm --network none --entrypoint sh "$image" -c 'command -v python3 >/dev/null && command -v perl >/dev/null && command -v cpanm >/dev/null && [ -x /usr/bin/chromium ] && [ -x /usr/bin/firefox ]' >/dev/null 2>&1; then
          printf '  [OK]    python3, perl, cpanm, chromium und firefox im Image\n'
        else
          printf '  [INFO]  Sprachen/Browser fehlen im Image; neu bauen: o --rebuild\n'
        fi
      else
        printf '  [INFO]  Image %s noch nicht gebaut (wird beim ersten o automatisch gebaut)\n' "$image"
      fi
    fi
    if [[ "$failed" -eq 0 ]]; then
      printf '\nAlles Notwendige ist vorhanden. Start: o\n'
      return 0
    fi
    printf '\nBitte die Punkte mit [FEHLT] beheben.\n'
    return 1
  fi

  if ! command -v docker >/dev/null 2>&1; then
    printf 'o: docker wurde nicht gefunden.\n'
    printf '   Debian/Ubuntu: sudo apt-get update && sudo apt-get install -y docker.io\n'
    printf '   Fedora:        sudo dnf install -y docker\n'
    printf '   Arch:          sudo pacman -S --needed docker\n'
    printf '   Oder:          https://docs.docker.com/engine/install/\n'
    return 127
  fi
  if ! docker info >/dev/null 2>&1; then
    printf 'o: Docker-Daemon ist nicht erreichbar.\n'
    printf '   Starten: sudo systemctl enable --now docker\n'
    if [[ -n "${USER:-}" ]]; then
      printf '   Rechte:  sudo usermod -aG docker "%s" && newgrp docker\n' "$USER"
    else
      printf '   Rechte:  sudo usermod -aG docker "$USER" && newgrp docker\n'
    fi
    return 1
  fi

  if [[ "$action" == clean ]]; then
    docker image rm -f "$image" || return 1
    return 0
  fi

  local has_image=0
  docker image inspect "$image" >/dev/null 2>&1 && has_image=1

  if [[ "$has_image" -eq 1 ]]; then
    local have_version
    have_version=$(docker image inspect --format '{{ index .Config.Labels "opencode.sandbox.version" }}' "$image" 2>/dev/null)
    [[ "$have_version" != "$image_version" ]] && has_image=0
  fi

  if [[ "$action" == build && "$has_image" -eq 1 ]]; then
    printf 'o: Image %s existiert bereits (neu bauen mit: o --rebuild).\n' "$image" >&2
  fi

  if [[ "$has_image" -eq 0 || "$action" == rebuild ]]; then
    local ctx
    ctx=$(mktemp -d) || return 1
    local -a bargs=(build --tag "$image" --file - --build-arg "OPENCODE_BASE_IMAGE=$base" --build-arg "OPENCODE_PACKAGES=$packages" --build-arg "OPENCODE_IMAGE_VERSION=$image_version")
    [[ "$action" == rebuild ]] && bargs+=(--pull --no-cache)
    printf 'o: baue Image %s (Basis: %s) ...\n' "$image" "$base" >&2
    if ! docker "${bargs[@]}" "$ctx" <<'DOCKERFILE'
ARG OPENCODE_BASE_IMAGE=ghcr.io/anomalyco/opencode:latest
FROM ${OPENCODE_BASE_IMAGE}
ARG OPENCODE_PACKAGES="git bash"
ARG OPENCODE_IMAGE_VERSION=5
LABEL opencode.sandbox.version=$OPENCODE_IMAGE_VERSION
RUN if [ -n "$OPENCODE_PACKAGES" ]; then apk add --no-cache $OPENCODE_PACKAGES; fi
RUN printf '#!/bin/sh\nexec /usr/bin/chromium --no-sandbox --disable-dev-shm-usage "$@"\n' > /usr/local/bin/chromium \
    && chmod +x /usr/local/bin/chromium \
    && ln -sf /usr/local/bin/chromium /usr/local/bin/chromium-browser \
    && ln -sf /usr/local/bin/chromium /usr/local/bin/chrome \
    && ln -sf /usr/local/bin/chromium /usr/local/bin/google-chrome
RUN rm -f /usr/lib/python3*/EXTERNALLY-MANAGED
RUN mkdir -p /workspace /home/opencode
ENV SHELL=/bin/bash
ENV PATH=/home/opencode/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
WORKDIR /workspace
DOCKERFILE
    then
      rm -rf "$ctx"
      printf 'o: Image-Build fehlgeschlagen.\n' >&2
      printf '   Pruefe die Internetverbindung zu ghcr.io und ob die apk-Pakete existieren.\n' >&2
      printf '   Ohne Zusatzpakete: OPENCODE_PACKAGES="" o --rebuild\n' >&2
      return 1
    fi
    rm -rf "$ctx"
    has_image=1
  fi

  if [[ "$action" == build || "$action" == rebuild ]]; then
    [[ $# -eq 0 ]] && return 0
    action=run
  fi

  if [[ "$workdir" == "/" ]]; then
    printf 'o: bitte nicht direkt aus / starten (der ganze Root wuerde gemountet).\n' >&2
    return 1
  fi
  if [[ -z "$host_home" ]]; then
    printf 'o: HOME konnte nicht ermittelt werden.\n' >&2
    printf '   Bitte HOME setzen oder getent installieren (z.B. libc-bin).\n' >&2
    return 1
  fi
  if ! mkdir -p "$host_config" "$host_data" "$host_state" \
      "$guest_home/.config/opencode" \
      "$guest_home/.local/share/opencode" \
      "$guest_home/.local/state/opencode" \
      "$guest_home/.cache"; then
    printf 'o: Konfigurations-, State- oder Home-Ordner konnten nicht angelegt werden.\n' >&2
    return 1
  fi

  local -a run_args=(
    run
    --rm
    --init
    --interactive
    --user "$uid:$gid"
    --read-only
    --cap-drop ALL
    --security-opt no-new-privileges:true
    --pids-limit "$pids"
    --memory "$memory"
    --memory-swap "$memory"
    --cpus "$cpus"
    --ulimit core=0:0
    --ulimit nofile=4096:8192
    --shm-size "$shm_size"
    --network "$network"
    --hostname opencode-sandbox
    --tmpfs "/tmp:rw,exec,nosuid,nodev,size=$tmp_size,mode=1777"
    --volume "$workdir:/workspace:rw"
    --volume "$guest_home:/home/opencode:rw"
    --volume "$host_config:/home/opencode/.config/opencode:rw"
    --volume "$host_data:/home/opencode/.local/share/opencode:rw"
    --volume "$host_state:/home/opencode/.local/state/opencode:rw"
    --workdir /workspace
    --env HOME=/home/opencode
    --env TMPDIR=/tmp
    --env SHELL=/bin/bash
    --env PATH=/home/opencode/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
    --env CHROME_BIN=/usr/local/bin/chromium
    --env PUPPETEER_EXECUTABLE_PATH=/usr/local/bin/chromium
    --env FIREFOX_BIN=/usr/bin/firefox
    --env PYTHONUSERBASE=/home/opencode/.local
    --env PERL_MM_OPT=INSTALL_BASE=/home/opencode/.local
    --env "PERL_MB_OPT=--install_base /home/opencode/.local"
    --env PERL5LIB=/home/opencode/.local/lib/perl5
    --env XDG_CONFIG_HOME=/home/opencode/.config
    --env XDG_DATA_HOME=/home/opencode/.local/share
    --env XDG_CACHE_HOME=/home/opencode/.cache
    --env XDG_STATE_HOME=/home/opencode/.local/state
    --env MOZ_DISABLE_CONTENT_SANDBOX=1
    --env MOZ_DISABLE_GMP_SANDBOX=1
    --env MOZ_DISABLE_GPU_SANDBOX=1
    --env MOZ_DISABLE_RDD_SANDBOX=1
    --env MOZ_DISABLE_SOCKET_PROCESS_SANDBOX=1
    --env MOZ_DISABLE_UTILITY_SANDBOX=1
    --env MOZ_CRASHREPORTER_DISABLE=1
    --env GIT_CONFIG_COUNT=1
    --env GIT_CONFIG_KEY_0=safe.directory
    --env GIT_CONFIG_VALUE_0=/workspace
  )
  [[ -t 0 && -t 1 ]] && run_args+=(--tty)
  [[ -n "${TERM:-}" ]] && run_args+=(--env "TERM=$TERM")
  [[ -n "${COLORTERM:-}" ]] && run_args+=(--env "COLORTERM=$COLORTERM")
  [[ -n "${TZ:-}" ]] && run_args+=(--env "TZ=$TZ")

  local git_name git_email
  if command -v git >/dev/null 2>&1; then
    git_name=$(git -C "$workdir" config user.name 2>/dev/null || true)
    git_email=$(git -C "$workdir" config user.email 2>/dev/null || true)
  fi
  [[ -n "$git_name" ]] && run_args+=(--env "GIT_AUTHOR_NAME=$git_name" --env "GIT_COMMITTER_NAME=$git_name")
  [[ -n "$git_email" ]] && run_args+=(--env "GIT_AUTHOR_EMAIL=$git_email" --env "GIT_COMMITTER_EMAIL=$git_email")

  if [[ "$action" == shell ]]; then
    if [[ $# -gt 0 ]]; then
      docker "${run_args[@]}" --entrypoint /bin/bash "$image" "$@"
    else
      docker "${run_args[@]}" --entrypoint /bin/bash "$image" -l
    fi
    return
  fi

  docker "${run_args[@]}" "$image" "$@"
}

arxiv() {
  # Extrahiere die Paper-ID aus verschiedenen Eingabeformaten
  local input="$1"
  local id=$(echo "$input" | grep -oP '(\d{4}\.\d{4,5}(v\d+)?)')

  if [[ -z "$id" ]]; then
    echo "Fehler: Konnte keine gültige arXiv-ID extrahieren."
    return 1
  fi

  # Titel von der arXiv Abstract-Seite holen
  local abs_url="https://arxiv.org/abs/${id}"
  local title=$(curl -s "$abs_url" | grep -oP '(?<=<title>)\[.*?\] (.*?)(?=</title>)' | sed 's/^\[.*\] //')

  if [[ -z "$title" ]]; then
    echo "Fehler: Konnte den Titel nicht ermitteln."
    return 1
  fi

  # Ungültige Zeichen für Dateinamen entfernen/ersetzen
  local safe_title=$(echo "$title" | sed 's/[\/\\:*?"<>|]/-/g')

  # PDF herunterladen
  local pdf_url="https://arxiv.org/pdf/${id}.pdf"
  local output_file="${safe_title}.pdf"

  echo "Lade herunter: ${safe_title}"
  echo "URL: ${pdf_url}"
  curl -L -o "$output_file" "$pdf_url"

  if [[ $? -eq 0 ]]; then
    echo "✓ Gespeichert als: ${output_file}"
  else
    echo "✗ Download fehlgeschlagen."
    return 1
  fi
}

o () {
        local image="${OPENCODE_IMAGE:-opencode-sandbox:latest}"
        local image_version="${OPENCODE_IMAGE_VERSION:-6}"
        local base="${OPENCODE_BASE_IMAGE:-ghcr.io/anomalyco/opencode:latest}"
        local packages="${OPENCODE_PACKAGES-git bash curl python3 py3-pip py3-virtualenv py3-setuptools py3-wheel uv perl perl-utils perl-app-cpanminus build-base python3-dev libffi-dev openssl-dev sqlite-dev readline-dev zlib-dev bzip2-dev xz-dev ncurses-dev chromium firefox ttf-dejavu fontconfig}"
        local cpus="${OPENCODE_CPUS:-2}"
        local memory="${OPENCODE_MEMORY:-4g}"
        local pids="${OPENCODE_PIDS:-1024}"
        local tmp_size="${OPENCODE_TMP_SIZE:-512m}"
        local shm_size="${OPENCODE_SHM_SIZE:-1g}"
        local network="${OPENCODE_NETWORK:-bridge}"
        local uid gid host_home host_config host_data host_state guest_home workdir
        uid=$(id -u)  || return 1
        gid=$(id -g)  || return 1
        host_home="${HOME:-}"
        if [[ -z "$host_home" ]] && command -v getent > /dev/null 2>&1
        then
                host_home=$(getent passwd "$uid" 2>/dev/null | cut -d: -f6)
        fi
        host_config="${host_home}/.config/opencode"
        host_data="${host_home}/.local/share/opencode"
        host_state="${host_home}/.local/state/opencode"
        guest_home="${OPENCODE_HOME_DIR:-${host_home}/.local/share/opencode-docker/home}"
        workdir="${PWD:-$(pwd)}"
        local registry="${base%%/*}"
        local action=run
        case "${1:-}" in
                (--help) cat <<'HELP'
o - opencode in einer Docker-Sandbox

Verwendung:
  o [opencode-Argumente...]   opencode im aktuellen Ordner starten
  o --continue                an opencode weiterreichen
  o session list              an opencode weiterreichen
  o -- [Argumente...]         erzwingt Weitergabe an opencode
  o --build [Argumente...]    Image bauen, falls es fehlt (ohne Args: nur bauen)
  o --rebuild [Argumente...]  Image zwingend neu bauen (ohne Args: nur bauen)
  o --shell [Argumente...]    Bash-Shell in der Sandbox oeffnen
  o --check                   Voraussetzungen pruefen und Hinweise anzeigen
  o --image                   lokalen Image-Namen anzeigen
  o --clean                   lokales Image loeschen
  o --help                    diese Hilfe

Alles ausser den oben genannten Optionen wird unveraendert an opencode
weitergegeben. Fuer die opencode-eigene Hilfe: o -- --help

Sicherheit und Limits:
  - nur der aktuelle Ordner ist als /workspace les- und schreibbar gemountet
  - ~/.config/opencode -> /home/opencode/.config/opencode (rw)
  - ~/.local/share/opencode -> /home/opencode/.local/share/opencode (rw)
  - ~/.local/state/opencode -> /home/opencode/.local/state/opencode (rw)
  - ~/.opencode ist nur die Host-Installation und wird nicht gemountet
  - /home/opencode ist ein eigenes, persistentes Home unter
    ~/.local/share/opencode-docker/home (nicht dein normales Home)
  - /tmp ist ein fluechtiges tmpfs-Dateisystem
  - Python 3, pip, venv, uv und Perl inkl. cpan/cpanm sind vorinstalliert;
    ~/.local/bin und ~/.local/lib/perl5 sind eingebunden
  - Chromium und Firefox inkl. Fonts sind installiert; Chromium laeuft
    ohne eigenen Sandbox-Start, weil der Container die Sandbox ist
  - Root-Dateisystem ist read-only, alle Capabilities sind entfernt
  - CPU, RAM und Prozessanzahl sind begrenzt; der Container laeuft als
    deine UID/GID, damit neue Dateien dir gehoeren
  - Veraltete/ungueltige Registry-Zugangsdaten (z.B. ghcr.io) blockieren
    den Build oeffentlicher Basisimages nicht: o versucht dann automatisch
    einen anonymen Build, ohne deine Docker-Config zu veraendern

Anpassbar per Umgebungsvariable:
  OPENCODE_IMAGE          lokaler Image-Name    (opencode-sandbox:latest)
  OPENCODE_BASE_IMAGE     offizielles Basisimage (ghcr.io/anomalyco/opencode:latest)
  OPENCODE_PACKAGES       apk-Pakete (git bash python3 py3-pip uv perl ...)
  OPENCODE_HOME_DIR       eigenes Container-Home
                          (Default: ~/.local/share/opencode-docker/home)
  OPENCODE_CPUS           2
  OPENCODE_MEMORY         4g
  OPENCODE_PIDS           1024
  OPENCODE_TMP_SIZE       512m
  OPENCODE_SHM_SIZE       1g
  OPENCODE_NETWORK        bridge
  DOCKER_CONFIG           Docker-Config-Verzeichnis (wird respektiert)
HELP
                        return 0 ;;
                (--check) action=check
                        shift ;;
                (--build) action=build
                        shift ;;
                (--rebuild) action=rebuild
                        shift ;;
                (--clean) action=clean
                        shift ;;
                (--image) printf '%s\n' "$image"
                        return 0 ;;
                (--shell) action=shell
                        shift ;;
                (--) shift ;;
        esac
        if [[ "$action" == check ]]
        then
                local failed=0
                printf 'Pruefe Voraussetzungen fuer die opencode-Docker-Sandbox:\n\n'
                if command -v docker > /dev/null 2>&1
                then
                        printf '  [OK]    %s\n' "$(docker --version 2>/dev/null)"
                else
                        printf '  [FEHLT] docker\n'
                        printf '          Debian/Ubuntu: sudo apt-get update && sudo apt-get install -y docker.io\n'
                        printf '          Fedora:        sudo dnf install -y docker\n'
                        printf '          Arch:          sudo pacman -S --needed docker\n'
                        printf '          Oder:          https://docs.docker.com/engine/install/\n'
                        failed=1
                fi
                if command -v docker > /dev/null 2>&1
                then
                        if docker info > /dev/null 2>&1
                        then
                                printf '  [OK]    Docker-Daemon erreichbar\n'
                        else
                                printf '  [FEHLT] Docker-Daemon nicht erreichbar\n'
                                printf '          Starten: sudo systemctl enable --now docker\n'
                                if [[ -n "${USER:-}" ]]
                                then
                                        printf '          Rechte:  sudo usermod -aG docker "%s" && newgrp docker\n' "$USER"
                                else
                                        printf '          Rechte:  sudo usermod -aG docker "$USER" && newgrp docker\n'
                                fi
                                failed=1
                        fi
                fi
                local cmd
                for cmd in bash id mktemp
                do
                        if command -v "$cmd" > /dev/null 2>&1
                        then
                                printf '  [OK]    %s\n' "$cmd"
                        else
                                printf '  [FEHLT] %s\n' "$cmd"
                                failed=1
                        fi
                done
                if command -v git > /dev/null 2>&1
                then
                        printf '  [OK]    git auf dem Host (optional, fuer Commit-Identitaet)\n'
                else
                        printf '  [INFO]  git auf dem Host fehlt (nicht notwendig; im Container ist git installiert)\n'
                fi
                if command -v opencode > /dev/null 2>&1
                then
                        printf '  [INFO]  opencode auf dem Host vorhanden (nicht notwendig; laeuft im Container)\n'
                else
                        printf '  [INFO]  opencode auf dem Host fehlt (nicht notwendig; laeuft im Container)\n'
                fi
                if command -v docker > /dev/null 2>&1 && docker info > /dev/null 2>&1
                then
                        if docker image inspect "$image" > /dev/null 2>&1
                        then
                                printf '  [OK]    Image %s vorhanden\n' "$image"
                                local oc_version
                                if oc_version=$(docker run --rm --network none --entrypoint opencode "$image" --version 2>/dev/null)
                                then
                                        oc_version=${oc_version%%$'\n'*}
                                        printf '  [OK]    opencode im Image lauffaehig (%s)\n' "$oc_version"
                                else
                                        printf '  [FEHLT] opencode im Image nicht lauffaehig\n'
                                        printf '          Image neu bauen: o --rebuild\n'
                                        failed=1
                                fi
                                local have_version
                                have_version=$(docker image inspect --format '{{ index .Config.Labels "opencode.sandbox.version" }}' "$image" 2>/dev/null)
                                if [[ "$have_version" == "$image_version" ]]
                                then
                                        printf '  [OK]    Image-Version %s\n' "$image_version"
                                else
                                        printf '  [INFO]  Image veraltet (wird beim naechsten o automatisch neu gebaut)\n'
                                fi
                                if docker run --rm --network none --entrypoint sh "$image" -c 'command -v python3 >/dev/null && command -v uv >/dev/null && command -v perl >/dev/null && command -v cpanm >/dev/null && [ -x /usr/bin/chromium ] && [ -x /usr/bin/firefox ]' > /dev/null 2>&1
                                then
                                        printf '  [OK]    python3, uv, perl, cpanm, chromium und firefox im Image\n'
                                else
                                        printf '  [INFO]  Sprachen/Browser fehlen im Image; neu bauen: o --rebuild\n'
                                fi
                        else
                                printf '  [INFO]  Image %s noch nicht gebaut (wird beim ersten o automatisch gebaut)\n' "$image"
                        fi
                        if ! docker manifest inspect "$base" > /dev/null 2>&1
                        then
                                local t
                                if t=$(mktemp -d 2>/dev/null)
                                then
                                        printf '{}\n' > "$t/config.json"
                                        if DOCKER_CONFIG="$t" docker manifest inspect "$base" > /dev/null 2>&1
                                        then
                                                printf '  [INFO]  Zugangsdaten fuer %s werden abgelehnt (veraltet/ungueltig)\n' "$registry"
                                                printf '          o baut automatisch anonym; dauerhaft: docker logout %s\n' "$registry"
                                        fi
                                        rm -rf "$t"
                                fi
                        fi
                fi
                if [[ "$failed" -eq 0 ]]
                then
                        printf '\nAlles Notwendige ist vorhanden. Start: o\n'
                        return 0
                fi
                printf '\nBitte die Punkte mit [FEHLT] beheben.\n'
                return 1
        fi
        if ! command -v docker > /dev/null 2>&1
        then
                printf 'o: docker wurde nicht gefunden.\n'
                printf '   Debian/Ubuntu: sudo apt-get update && sudo apt-get install -y docker.io\n'
                printf '   Fedora:        sudo dnf install -y docker\n'
                printf '   Arch:          sudo pacman -S --needed docker\n'
                printf '   Oder:          https://docs.docker.com/engine/install/\n'
                return 127
        fi
        if ! docker info > /dev/null 2>&1
        then
                printf 'o: Docker-Daemon ist nicht erreichbar.\n'
                printf '   Starten: sudo systemctl enable --now docker\n'
                if [[ -n "${USER:-}" ]]
                then
                        printf '   Rechte:  sudo usermod -aG docker "%s" && newgrp docker\n' "$USER"
                else
                        printf '   Rechte:  sudo usermod -aG docker "$USER" && newgrp docker\n'
                fi
                return 1
        fi
        if [[ "$action" == clean ]]
        then
                docker image rm -f "$image" || return 1
                return 0
        fi
        local has_image=0
        docker image inspect "$image" > /dev/null 2>&1 && has_image=1
        if [[ "$has_image" -eq 1 ]]
        then
                local have_version
                have_version=$(docker image inspect --format '{{ index .Config.Labels "opencode.sandbox.version" }}' "$image" 2>/dev/null)
                [[ "$have_version" != "$image_version" ]] && has_image=0
        fi
        if [[ "$action" == build && "$has_image" -eq 1 ]]
        then
                printf 'o: Image %s existiert bereits (neu bauen mit: o --rebuild).\n' "$image" >&2
        fi
        if [[ "$has_image" -eq 0 || "$action" == rebuild ]]
        then
                local ctx
                ctx=$(mktemp -d)  || return 1

                # Wenn konfigurierte Registry-Zugangsdaten abgelehnt werden, oeffentliche
                # Basisimages aber anonym erreichbar sind, nutze fuer den Build eine
                # temporaere, leere Docker-Config. Die Config des Nutzers bleibt unberuehrt.
                local build_docker_config="${DOCKER_CONFIG:-${host_home}/.docker}"
                local clean_config=""
                if ! docker manifest inspect "$base" > /dev/null 2>&1
                then
                        clean_config=$(mktemp -d)  || { rm -rf "$ctx"; return 1; }
                        printf '{}\n' > "$clean_config/config.json"
                        if DOCKER_CONFIG="$clean_config" docker manifest inspect "$base" > /dev/null 2>&1
                        then
                                printf 'o: Zugangsdaten fuer %s werden abgelehnt (veraltet/ungueltig).\n' "$registry" >&2
                                printf 'o: nutze anonymen Pull; deine Docker-Config bleibt unveraendert.\n' >&2
                                printf 'o: dauerhaft beheben mit: docker logout %s\n' "$registry" >&2
                                build_docker_config="$clean_config"
                        else
                                rm -rf "$clean_config"
                                clean_config=""
                        fi
                fi

                cat > "$ctx/Dockerfile" <<'DOCKERFILE'
ARG OPENCODE_BASE_IMAGE=ghcr.io/anomalyco/opencode:latest
FROM ${OPENCODE_BASE_IMAGE}
ARG OPENCODE_PACKAGES="git bash"
ARG OPENCODE_IMAGE_VERSION=6
LABEL opencode.sandbox.version=$OPENCODE_IMAGE_VERSION
RUN if [ -n "$OPENCODE_PACKAGES" ]; then apk add --no-cache $OPENCODE_PACKAGES; fi
RUN command -v uv >/dev/null 2>&1 || apk add --no-cache uv
RUN printf '#!/bin/sh\nexec /usr/bin/chromium --no-sandbox --disable-dev-shm-usage "$@"\n' > /usr/local/bin/chromium \
    && chmod +x /usr/local/bin/chromium \
    && ln -sf /usr/local/bin/chromium /usr/local/bin/chromium-browser \
    && ln -sf /usr/local/bin/chromium /usr/local/bin/chrome \
    && ln -sf /usr/local/bin/chromium /usr/local/bin/google-chrome
RUN rm -f /usr/lib/python3*/EXTERNALLY-MANAGED
RUN mkdir -p /workspace /home/opencode
ENV SHELL=/bin/bash
ENV PATH=/home/opencode/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
WORKDIR /workspace
DOCKERFILE

                local -a bargs=(build --tag "$image" --file "$ctx/Dockerfile" --build-arg "OPENCODE_BASE_IMAGE=$base" --build-arg "OPENCODE_PACKAGES=$packages" --build-arg "OPENCODE_IMAGE_VERSION=$image_version")
                [[ "$action" == rebuild ]] && bargs+=(--pull --no-cache)
                printf 'o: baue Image %s (Basis: %s) ...\n' "$image" "$base" >&2
                if ! DOCKER_CONFIG="$build_docker_config" docker "${bargs[@]}" "$ctx"
                then
                        [[ -n "$clean_config" ]] && rm -rf "$clean_config"
                        rm -rf "$ctx"
                        printf 'o: Image-Build fehlgeschlagen.\n' >&2
                        printf '   Pruefe die Internetverbindung zu %s und ob die apk-Pakete existieren.\n' "$registry" >&2
                        printf '   Bei Auth-Fehlern: docker logout %s (oder OPENCODE_BASE_IMAGE anpassen).\n' "$registry" >&2
                        printf '   Ohne Zusatzpakete: OPENCODE_PACKAGES="" o --rebuild\n' >&2
                        return 1
                fi
                [[ -n "$clean_config" ]] && rm -rf "$clean_config"
                rm -rf "$ctx"
                has_image=1
        fi
        if [[ "$action" == build || "$action" == rebuild ]]
        then
                [[ $# -eq 0 ]] && return 0
                action=run
        fi
        if [[ "$workdir" == "/" ]]
        then
                printf 'o: bitte nicht direkt aus / starten (der ganze Root wuerde gemountet).\n' >&2
                return 1
        fi
        if [[ -z "$host_home" ]]
        then
                printf 'o: HOME konnte nicht ermittelt werden.\n' >&2
                printf '   Bitte HOME setzen oder getent installieren (z.B. libc-bin).\n' >&2
                return 1
        fi
        if ! mkdir -p "$host_config" "$host_data" "$host_state" "$guest_home/.config/opencode" "$guest_home/.local/share/opencode" "$guest_home/.local/state/opencode" "$guest_home/.cache"
        then
                printf 'o: Konfigurations-, State- oder Home-Ordner konnten nicht angelegt werden.\n' >&2
                return 1
        fi
        local -a run_args=(run --rm --init --interactive --user "$uid:$gid" --read-only --cap-drop ALL --security-opt no-new-privileges:true --pids-limit "$pids" --memory "$memory" --memory-swap "$memory" --cpus "$cpus" --ulimit core=0:0 --ulimit nofile=4096:8192 --shm-size "$shm_size" --network "$network" --hostname opencode-sandbox --tmpfs "/tmp:rw,exec,nosuid,nodev,size=$tmp_size,mode=1777" --volume "$workdir:/workspace:rw" --volume "$guest_home:/home/opencode:rw" --volume "$host_config:/home/opencode/.config/opencode:rw" --volume "$host_data:/home/opencode/.local/share/opencode:rw" --volume "$host_state:/home/opencode/.local/state/opencode:rw" --workdir /workspace --env HOME=/home/opencode --env TMPDIR=/tmp --env SHELL=/bin/bash --env PATH=/home/opencode/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin --env CHROME_BIN=/usr/local/bin/chromium --env PUPPETEER_EXECUTABLE_PATH=/usr/local/bin/chromium --env FIREFOX_BIN=/usr/bin/firefox --env PYTHONUSERBASE=/home/opencode/.local --env PERL_MM_OPT=INSTALL_BASE=/home/opencode/.local --env "PERL_MB_OPT=--install_base /home/opencode/.local" --env PERL5LIB=/home/opencode/.local/lib/perl5 --env XDG_CONFIG_HOME=/home/opencode/.config --env XDG_DATA_HOME=/home/opencode/.local/share --env XDG_CACHE_HOME=/home/opencode/.cache --env XDG_STATE_HOME=/home/opencode/.local/state --env MOZ_DISABLE_CONTENT_SANDBOX=1 --env MOZ_DISABLE_GMP_SANDBOX=1 --env MOZ_DISABLE_GPU_SANDBOX=1 --env MOZ_DISABLE_RDD_SANDBOX=1 --env MOZ_DISABLE_SOCKET_PROCESS_SANDBOX=1 --env MOZ_DISABLE_UTILITY_SANDBOX=1 --env MOZ_CRASHREPORTER_DISABLE=1 --env GIT_CONFIG_COUNT=1 --env GIT_CONFIG_KEY_0=safe.directory --env GIT_CONFIG_VALUE_0=/workspace)
        [[ -t 0 && -t 1 ]] && run_args+=(--tty)
        [[ -n "${TERM:-}" ]] && run_args+=(--env "TERM=$TERM")
        [[ -n "${COLORTERM:-}" ]] && run_args+=(--env "COLORTERM=$COLORTERM")
        [[ -n "${TZ:-}" ]] && run_args+=(--env "TZ=$TZ")
        local git_name git_email
        if command -v git > /dev/null 2>&1
        then
                git_name=$(git -C "$workdir" config user.name 2>/dev/null || true)
                git_email=$(git -C "$workdir" config user.email 2>/dev/null || true)
        fi
        [[ -n "$git_name" ]] && run_args+=(--env "GIT_AUTHOR_NAME=$git_name" --env "GIT_COMMITTER_NAME=$git_name")
        [[ -n "$git_email" ]] && run_args+=(--env "GIT_AUTHOR_EMAIL=$git_email" --env "GIT_COMMITTER_EMAIL=$git_email")
        if [[ "$action" == shell ]]
        then
                if [[ $# -gt 0 ]]
                then
                        docker "${run_args[@]}" --entrypoint /bin/bash "$image" "$@"
                else
                        docker "${run_args[@]}" --entrypoint /bin/bash "$image" -l
                fi
                return
        fi
        docker "${run_args[@]}" "$image" "$@"
}
