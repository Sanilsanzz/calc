Container(
  width: double.infinity,
  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 31),
  decoration: const BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(14),
      topRight: Radius.circular(14),  
    ),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ProfilePicAvatar(
        networkImage: widget.extras.contact!.thumbImage,
        size: 125,
      ),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    (widget.extras.contact?.name == null ||
                      widget.extras.contact!.name.isEmpty ||
                      widget.extras.contact!.name.toLowerCase() == 'null')
                          ? widget.extras.contact!.phoneNumber
                          : widget.extras.contact!.name,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .getTonalPalette(25),
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                  ),
                ),
                if(widget.extras.contactRecord?.importSource=="LI") ...[
                  const SizedBox(width: 12),
                  SvgPicture.asset(
                    Assets.linkedInIcon,
                    height: 18,
                    width: 18,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ],
  ),
)
